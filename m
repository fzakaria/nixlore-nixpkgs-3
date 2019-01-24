From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/xserver: add option to install custom xkb layouts
Date: Thu, 24 Jan 2019 02:48:31 +0000
Message-ID: <47764.rc250449921@nixpkgs.nixlore.dev>
In-Reply-To: <47764.patch.171d5c92004c@nixpkgs.nixlore.dev>
References: <47764@nixpkgs.nixlore.dev> <47764.patch.171d5c92004c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47764#discussion_r250449921
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/extra-layouts.nix b/nixos/modules/services/x11/extra-layouts.nix
> @@ -0,0 +1,150 @@
> [...]
> +
> +      ckbcomp = super.ckbcomp.override {
> +        xkeyboard_config = xkb_patched;
> +      };
> +
> +      xkbvalidate = super.xkbvalidate.override {
> +        libxkbcommon = super.libxkbcommon.override {
> +          xkeyboard_config = xkb_patched;

Having to override everything that uses xkb manually isn't very nice. By changing xorg's `xkeyboard_config` attribute you should be able to change those all with one setting (unless I'm missing something).
