From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/xserver: add option to install custom xkb layouts
Date: Thu, 24 Jan 2019 08:42:11 +0000
Message-ID: <47764.rc250507586@nixpkgs.nixlore.dev>
In-Reply-To: <47764.rc250449921@nixpkgs.nixlore.dev>
References: <47764@nixpkgs.nixlore.dev> <47764.rc250449921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47764#discussion_r250507586
X-GitHub-Login: rnhmjoj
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

In theory yes, but that would require to recompile a huge amount of software. This trick minimizes that to only a few packages.
