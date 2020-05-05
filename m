From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] systemd: build with cryptsetup support, add cryptsetup generators
Date: Tue, 05 May 2020 19:51:48 +0000
Message-ID: <66856.rc420366336@nixpkgs.nixlore.dev>
In-Reply-To: <66856.rc420299075@nixpkgs.nixlore.dev>
References: <66856@nixpkgs.nixlore.dev> <66856.rc420299075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66856#discussion_r420366336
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

hmmmh - not sure about this one. I personally prefer keeping these hacks inside the specific derivation that needs it, to reduce clutter in `all-packages.nix`. I'd like to keep it consitent with `gnupg-minimal` above.
