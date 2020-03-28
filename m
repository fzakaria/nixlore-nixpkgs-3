From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] picard: add optional qtmultimedia dependency
Date: Sat, 28 Mar 2020 09:16:32 +0000
Message-ID: <83482.rc399640245@nixpkgs.nixlore.dev>
In-Reply-To: <83482.rc399456544@nixpkgs.nixlore.dev>
References: <83482@nixpkgs.nixlore.dev> <83482.rc399456544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83482#discussion_r399640245
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/picard/default.nix b/pkgs/applications/audio/picard/default.nix
> @@ -13,7 +22,17 @@ in pythonPackages.buildPythonApplication rec {
>      sha256 = "0xalg4dvaqb396h4s6gzxnplgv1lcvsczmmrlhyrj0kfj10amhsj";
>    };
>  
> -  nativeBuildInputs = [ gettext qt5.wrapQtAppsHook qt5.qtbase ];
> +  nativeBuildInputs = [ gettext qt5.wrapQtAppsHook qt5.qtbase ]

However, this wrap hook is still needed for the many qt plugins environments.
