From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/xserver: add option to install custom xkb layouts
Date: Fri, 25 Jan 2019 21:50:24 +0000
Message-ID: <47764.rc251147598@nixpkgs.nixlore.dev>
In-Reply-To: <47764.rc251089302@nixpkgs.nixlore.dev>
References: <47764@nixpkgs.nixlore.dev> <47764.rc251089302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47764#discussion_r251147598
X-GitHub-Login: rnhmjoj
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

Yeah, but it doesn't really work: see #31138.
