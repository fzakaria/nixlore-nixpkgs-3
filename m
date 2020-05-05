From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] systemd: build with cryptsetup support, add cryptsetup generators
Date: Tue, 05 May 2020 17:54:58 +0000
Message-ID: <66856.rc420299075@nixpkgs.nixlore.dev>
In-Reply-To: <66856.patch.0a41d69968cc@nixpkgs.nixlore.dev>
References: <66856@nixpkgs.nixlore.dev> <66856.patch.0a41d69968cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66856#discussion_r420299075
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -30,6 +31,10 @@ let gnupg-minimal = gnupg.override {
>    zlib = null;
>    bzip2 = null;
>  };
> +
> +# to avoid circular dependencies, build cryptsetup with a lvm2 without udev support
> +_cryptsetup = cryptsetup.override { lvm2 = lvm2.override { udev = null; }; };

Don't we usually do these in `all-packages.nix`? There is no real usage for `lvm2` in this package beyond this. It is some detail that we have to take care of because of how we wire things (Nix) and not how systemd is being built.
