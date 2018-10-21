From: "zraexy" <zraexy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] marble: Fix include install to dev output
Date: Sun, 21 Oct 2018 14:58:10 +0000
Message-ID: <48764.rc226865871@nixpkgs.nixlore.dev>
In-Reply-To: <48764.rc226854769@nixpkgs.nixlore.dev>
References: <48764@nixpkgs.nixlore.dev> <48764.rc226854769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48764#discussion_r226865871
X-GitHub-Login: zraexy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/kde/marble.nix b/pkgs/applications/kde/marble.nix
> @@ -14,4 +14,7 @@ mkDerivation {
>      qtscript qtsvg qtquickcontrols qtwebkit shared-mime-info krunner kparts
>      knewstuff gpsd
>    ];
> +  preConfigure = ''
> +    cmakeFlags+=" -DINCLUDE_INSTALL_DIR=''${!outputDev}/include"

I'm not saying it's a common thing but there is precedent for it in-tree:
[untrunc](https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/video/untrunc/default.nix) overrides [libav_12](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/libav/default.nix) removing `dev`
[systemd-cryptsetup-generator](https://github.com/NixOS/nixpkgs/blob/master/pkgs/os-specific/linux/systemd/cryptsetup-generator.nix) overrides [systemd](https://github.com/NixOS/nixpkgs/blob/master/pkgs/os-specific/linux/systemd/default.nix) removing `dev`
