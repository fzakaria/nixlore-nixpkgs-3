From: "KoviRobi" <KoviRobi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: My `/nix/var/nix/gcroots/profiles` symlinks to `/mnt/nixos/nix/var/nix/profiles` instead of just `/nix/var/nix/profiles`
Date: Mon, 16 Dec 2019 17:32:35 +0000
Message-ID: <73812.c566162293@nixpkgs.nixlore.dev>
In-Reply-To: <73812@nixpkgs.nixlore.dev>
References: <73812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73812#issuecomment-566162293
X-GitHub-Login: KoviRobi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is the stack trace of what creates that symlink
[gdb-nix-create-symlink-gcroots-profiles.txt](https://github.com/NixOS/nixpkgs/files/3969358/gdb-nix-create-symlink-gcroots-profiles.txt)

And looking at it, the problem symlink gets created here 
https://github.com/NixOS/nix/blob/f800d450b78091835ab7ca67847d76e75d877a24/src/libstore/local-store.cc#L72

`stateDir` is `/mnt/nix/var/nix/`, `realStoreDir` is `/mnt/nix/store`, `rootDir` is `/mnt`, perhaps it should strip `rootDir` from `stateDir`? Though I am not certain that it is the responsibility of `nix` to handle this, perhaps `nixos-install --root XXX` should create the GC directory with the correct symlink so that
https://github.com/NixOS/nix/blob/f800d450b78091835ab7ca67847d76e75d877a24/src/libstore/local-store.cc#L70
doesn't get triggered?

Or perhaps nixos-install could copy store, nixos-enter, then build&install? This could potentially prevent other bugs, e.g. with `builtins.readFile (pkgs.runCommandNoCC)` (see https://github.com/KoviRobi/nixos-config/commit/a88a2a29d18985a37559be38f82a7baeadf382b8)
