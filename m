From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GnuTLS fails to build for non-default nix store: Several packages fails to build because of mismatched sha256 hash
Date: Sat, 25 Nov 2017 23:48:39 +0000
Message-ID: <32052.c346973853@nixpkgs.nixlore.dev>
In-Reply-To: <32052@nixpkgs.nixlore.dev>
References: <32052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32052#issuecomment-346973853
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some of the sources necessary to build the packages are no longer available or have changed, which results in hash mismatch errors. (The `master` branch must be better in this respect than the `release-17.09` branch.) This does not affect `/nix/store` because the sources for `/nix/store` are cached on Hydra and at cache.nixos.org. Occasionally we discover such issues and fix them.

> Many common packages are building fine except few. I am wondering if there is a way to override these default if not specified as override option in the package definition itself. I have heard about overlay but haven't been able to get it working.

Just clone this repo, build from it, and edit what is necessary to fix the build. Then please submit your fixes for the benefit of the others.

You may have better experience with Nix in chroot. I have not used it, but [nix-user-chroot](https://github.com/lethalman/nix-user-chroot) may work.
