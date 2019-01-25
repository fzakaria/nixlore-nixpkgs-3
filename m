From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/xserver: add option to install custom xkb layouts
Date: Fri, 25 Jan 2019 23:18:33 +0000
Message-ID: <47764.rc251166249@nixpkgs.nixlore.dev>
In-Reply-To: <47764.rc251162460@nixpkgs.nixlore.dev>
References: <47764@nixpkgs.nixlore.dev> <47764.rc251162460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47764#discussion_r251166249
X-GitHub-Login: rnhmjoj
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

Uhm, does `patchIn`, which needs `pkgs.ed`, has to be moved in the overlay as well?
