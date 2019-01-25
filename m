From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/xserver: add option to install custom xkb layouts
Date: Fri, 25 Jan 2019 18:34:07 +0000
Message-ID: <47764.rc251089302@nixpkgs.nixlore.dev>
In-Reply-To: <47764.patch.171d5c92004c@nixpkgs.nixlore.dev>
References: <47764@nixpkgs.nixlore.dev> <47764.patch.171d5c92004c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47764#discussion_r251089302
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/extra-layouts.nix b/nixos/modules/services/x11/extra-layouts.nix
> @@ -0,0 +1,154 @@
> [...]
> +    # Only the following packages are necesary to set
> +    # a custom layout anyway:
> +    nixpkgs.overlays = lib.singleton (self: super: {
> +      xorg = super.xorg // {
> +        xorgserver = super.xorg.xorgserver.overrideAttrs (old: {
> +          configureFlags = old.configureFlags ++ [
> +            "--with-xkb-bin-directory=${self.xorg.xkbcomp}/bin"
> +            "--with-xkb-path=${xkb_patched}/share/X11/xkb"

Oh actually, doesn't the `services.xserver.xkbDir` option do the same, but without having to recompile?
