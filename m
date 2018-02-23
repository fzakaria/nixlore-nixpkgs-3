From: "florianjacob" <florianjacob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Installing NixOS in a container with a non-NixOS host is painful
Date: Fri, 23 Feb 2018 09:48:29 +0000
Message-ID: <9884.c367961194@nixpkgs.nixlore.dev>
In-Reply-To: <9884@nixpkgs.nixlore.dev>
References: <9884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9884#issuecomment-367961194
X-GitHub-Login: florianjacob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We might be able to work around needing to modify the init part of the tarball by adding this to the Exec section:
```
[Exec]
Boot=no
Parameters=/init
```

The `/init` link itself is created at: https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/profiles/docker-container.nix#L25

Using the `storeContents` attribute, we could either:

a) change the link from `/init` to `/sbin/init`
b) add the `/sbin/init` link on top for both docker and lxc, or only the lxc image.
c) if the `[Exec]` workaround works, leave it as is, and document the remaining required setup e.g. in the https://nixos.wiki
