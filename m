From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openshot: use wrapQtAppsHook
Date: Tue, 06 Aug 2019 11:18:55 +0000
Message-ID: <66185.rc311009418@nixpkgs.nixlore.dev>
In-Reply-To: <66185.patch.1b7f58928ee8@nixpkgs.nixlore.dev>
References: <66185@nixpkgs.nixlore.dev> <66185.patch.1b7f58928ee8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66185#discussion_r311009418
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/openshot-qt/default.nix b/pkgs/applications/video/openshot-qt/default.nix
> @@ -13,18 +14,26 @@ python3Packages.buildPythonApplication rec {
>      sha256 = "0mg63v36h7l8kv2sgf6x8c1n3ygddkqqwlciz7ccxpbm4x1idqba";
>    };
>  
> -  nativeBuildInputs = [ doxygen wrapGAppsHook ];
> +  nativeBuildInputs = [ doxygen wrapGAppsHook wrapQtAppsHook ];

`wrapQtAppsHook` is included by `mkDerivationWith`.
