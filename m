From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] toybox: init at 0.8.0
Date: Mon, 18 Feb 2019 00:46:00 +0000
Message-ID: <55367.rc257533443@nixpkgs.nixlore.dev>
In-Reply-To: <55367.patch.88e69dbc5206@nixpkgs.nixlore.dev>
References: <55367@nixpkgs.nixlore.dev> <55367.patch.88e69dbc5206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55367#discussion_r257533443
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/toybox/default.nix b/pkgs/tools/misc/toybox/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +
> +  depsBuildBuild = [ buildPackages.stdenv.cc ];
> +  buildInputs = lib.optionals enableStatic [ stdenv.cc.libc stdenv.cc.libc.static ];
> +
> +  postPatch = "patchShebangs scripts";
> +
> +  configurePhase = ''
> +    make ${if enableMininal then "allnoconfig" else if stdenv.isFreeBSD then "freebsd_defconfig" else if stdenv.isDarwin then "macos_defconfig" else "defconfig"}

Use line breaks to make this line shorter
