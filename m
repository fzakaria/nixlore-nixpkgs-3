From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] electrum: update for the Qt5 change (#65399)
Date: Fri, 30 Aug 2019 07:08:16 +0000
Message-ID: <67727.rc319382088@nixpkgs.nixlore.dev>
In-Reply-To: <67727.patch.3d5144a554b4@nixpkgs.nixlore.dev>
References: <67727@nixpkgs.nixlore.dev> <67727.patch.3d5144a554b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67727#discussion_r319382088
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/electrum/default.nix b/pkgs/applications/misc/electrum/default.nix
> @@ -54,6 +54,8 @@ python3Packages.buildPythonApplication rec {
>      cp -ar ${tests} $sourceRoot/electrum/tests
>    '';
>  
> +  nativeBuildInputs = [ qt5.wrapQtAppsHook qt5.qtbase ];

Because qt is optional I'd think this would need to be conditioned on `withQt`?
`qtbase` shouldn't be needed also, especially natively.
