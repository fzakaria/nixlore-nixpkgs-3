From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/xserver: add option to install custom xkb layouts
Date: Mon, 22 Jul 2019 12:11:04 +0000
Message-ID: <47764.rc305810378@nixpkgs.nixlore.dev>
In-Reply-To: <47764.rc305620960@nixpkgs.nixlore.dev>
References: <47764@nixpkgs.nixlore.dev> <47764.rc305620960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47764#discussion_r305810378
X-GitHub-Login: infinisil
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

Yeah, but it would make a difference if a different overlay after this one overwrote `libxkbcommon`. With `super` it would not apply, with `self` it would.
