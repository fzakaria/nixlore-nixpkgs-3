From: "zraexy" <zraexy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] marble: Fix include install to dev output
Date: Sun, 21 Oct 2018 13:05:16 +0000
Message-ID: <48764.rc226862280@nixpkgs.nixlore.dev>
In-Reply-To: <48764.rc226854769@nixpkgs.nixlore.dev>
References: <48764@nixpkgs.nixlore.dev> <48764.rc226854769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48764#discussion_r226862280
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

I wasn't aware that the `placeholder` builtin had been added.
The nice thing about using `outputDev` is that it's valid regardless of whether or not a separate `dev` output exists.
