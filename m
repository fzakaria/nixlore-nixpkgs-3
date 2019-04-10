From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sddm: 0.18.0 -> 0.18.1
Date: Wed, 10 Apr 2019 14:56:39 +0000
Message-ID: <58627.rc274005449@nixpkgs.nixlore.dev>
In-Reply-To: <58627.patch.60a9e6177d85@nixpkgs.nixlore.dev>
References: <58627@nixpkgs.nixlore.dev> <58627.patch.60a9e6177d85@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58627#discussion_r274005449
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/display-managers/sddm/default.nix b/pkgs/applications/display-managers/sddm/default.nix
> @@ -41,11 +41,11 @@ in mkDerivation rec {
> [...]
>  
> -  preConfigure = ''
> -    export cmakeFlags="$cmakeFlags -DQT_IMPORTS_DIR=$out/$qtQmlPrefix -DCMAKE_INSTALL_SYSCONFDIR=$out/etc -DSYSTEMD_SYSTEM_UNIT_DIR=$out/lib/systemd/system"
> -  '';
> +    "-DQT_IMPORTS_DIR=${placeholder "out"}/${qtbase.qtQmlPrefix}"
> +    "-DCMAKE_INSTALL_SYSCONFDIR=${placeholder "out"}/etc"
> +    "-DSYSTEMD_SYSTEM_UNIT_DIR=${placeholder "out"}/lib/systemd/system"
> +  ];

Isn't there a `cmakeFlags` attribute available? Not sure though!
