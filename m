From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_nixos/displayManager:_only_install_wayland_sess?= =?utf-8?q?ions_if_they_exist_in_=E2=80=A6?=
Date: Thu, 03 Jan 2019 10:49:02 +0000
Message-ID: <52660.rc244963750@nixpkgs.nixlore.dev>
In-Reply-To: <52660.rc244960383@nixpkgs.nixlore.dev>
References: <52660@nixpkgs.nixlore.dev> <52660.rc244960383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52660#discussion_r244963750
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/display-managers/default.nix b/nixos/modules/services/x11/display-managers/default.nix
> @@ -194,9 +194,12 @@ let
> [...]
>        '') cfg.displayManager.extraSessionFilePackages}
>  
> -      mkdir -p "$out/share/wayland-sessions"
> +      
>        ${concatMapStrings (pkg: ''
> -        ${xorg.lndir}/bin/lndir ${pkg}/share/wayland-sessions $out/share/wayland-sessions
> +        if test -d ${pkg}/share/wayland-sessions; then
> +          mkdir -p "$out/share/wayland-sessions"

Nope, looks like `lndir fromdir todir` will fail if `todir` doesn't exist already.
