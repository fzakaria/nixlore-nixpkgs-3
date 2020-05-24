From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] systemd: build with cryptsetup support, add cryptsetup generators
Date: Sun, 24 May 2020 00:44:56 +0000
Message-ID: <66856.rc429589011@nixpkgs.nixlore.dev>
In-Reply-To: <66856.rc420299075@nixpkgs.nixlore.dev>
References: <66856@nixpkgs.nixlore.dev> <66856.rc420299075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66856#discussion_r429589011
X-GitHub-Login: flokli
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

I did dig a bit deeper. `cryptsetup` really only uses the `devmapper` library which is shipped with `lvm2`. So `cryptsetup` in general is perfectly fine with a `lvm2` without udev.

This means, we're perfectly fine building `cryptsetup` defined in `all-packages.nix` this way, and I can remove the `_cryptsetup` here.

I also did some closure slimming by introducing multiple outputs for the `lvm2` derivation and disabling the `cmdlib` library, which only seems to be used to [simplify LV management tasks via a web interface](https://www.redhat.com/archives/linux-lvm/2008-September/msg00029.html) (?)
