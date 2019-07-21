From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/xserver: add option to install custom xkb layouts
Date: Sun, 21 Jul 2019 23:27:47 +0000
Message-ID: <47764.rc305641044@nixpkgs.nixlore.dev>
In-Reply-To: <47764.rc305620960@nixpkgs.nixlore.dev>
References: <47764@nixpkgs.nixlore.dev> <47764.rc305620960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47764#discussion_r305641044
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/extra-layouts.nix b/nixos/modules/services/x11/extra-layouts.nix
> @@ -0,0 +1,232 @@
> [...]
> +      };
> +
> +      ckbcomp = super.ckbcomp.override {
> +        xkeyboard_config = self.xkb_patched;
> +      };
> +
> +      xkbvalidate = super.xkbvalidate.override {
> +        libxkbcommon = super.libxkbcommon.override {

It doesn't seem to make a difference, though: the build produces the exact same hash.
