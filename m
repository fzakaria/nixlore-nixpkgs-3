From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/xserver: add option to install custom xkb layouts
Date: Fri, 25 Jan 2019 22:57:17 +0000
Message-ID: <47764.rc251162460@nixpkgs.nixlore.dev>
In-Reply-To: <47764.patch.171d5c92004c@nixpkgs.nixlore.dev>
References: <47764@nixpkgs.nixlore.dev> <47764.patch.171d5c92004c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47764#discussion_r251162460
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/extra-layouts.nix b/nixos/modules/services/x11/extra-layouts.nix
> @@ -0,0 +1,154 @@
> [...]
> +      </layout>
> +      .
> +      w
> +      EOF
> +      cp rules/base.xml.in rules/base.evdev.xml.in
> +  '';
> +
> +  xkb_patched = pkgs.xorg.xkeyboardconfig.overrideAttrs (old: {

I just noticed this, you're defining `xkb_patched` in terms of `pkgs`, but then use `xkb_patched` in an overlay below, but `pkgs` needs to evaluate all overlays to evaluate, so I think this means it needs to evaluate nixpkgs twice to get the results. You should define `xkb_patched` within the overlay (in terms of `self`) instead
