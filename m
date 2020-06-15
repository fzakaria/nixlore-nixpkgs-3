From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to bind mount on certain hard drives
Date: Mon, 15 Jun 2020 03:45:57 +0000
Message-ID: <67465.c643886723@nixpkgs.nixlore.dev>
In-Reply-To: <67465@nixpkgs.nixlore.dev>
References: <67465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67465#issuecomment-643886723
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I can explain the cases that this happens in, and also what options we have to improve things here.

First, the easiest way to reproduce this is to just run `chmod 750 /mnt` and try to do an install that will require building a derivation not in either your local cache or the remote cache.

That last bit is why it only sometimes happens. If `nix` downloads a file from a cache into a `/mnt/root/nix/store` with bad `/mnt` permissions, all is fine there. Even though `/mnt` forbids 'other' access, `nix` is running as root and can ignore those permissions entirely (root has CAP_FOWNER more specifically).

However, if nix has to build a derivation, it has to spin up a builder... And builders run in a user namespace with uids and gids mapped and significantly less permissions. That builder is what's spitting out that error.

We've specifically seen this with the [`NetworkManager.conf` derivation](https://github.com/NixOS/nixpkgs/blob/9d0c3ffe6783d59b427d018e8341e0084737fde9/nixos/modules/services/networking/networkmanager.nix#L24-L52), because, well, that's not really something that can be copied from the cache (requires mac address, etc) and so is getting instantiated each time.

Hopefully the above makes sense. Basically, you don't need a reasonable tree of permissions for copying stuff into the nix store, but you do for nix to spawn a builder that then operates on that store.

So, what are our options to fix this?
1. nix could do a better job of recognizing `EACCES` and try to present a useful error message, possibly walking up the filesystem tree itself to do so.
Unfortunately, that seems kinda tricky to do correctly. The kernel gives us back EACCES, and it's not like we can actually derive why reliably (i.e. we don't know if it's selinux, or filesystem permissions or what).
2. nix-install could add additional validation.
I implemented this over here:  #90431
Basically, it can walk the tree itself and verify permissions seem right.
