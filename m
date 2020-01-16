From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] krop: Add wrapQtAppsHook.
Date: Thu, 16 Jan 2020 15:40:15 +0000
Message-ID: <77356.rc367489618@nixpkgs.nixlore.dev>
In-Reply-To: <77356.patch.7d14a45b5157@nixpkgs.nixlore.dev>
References: <77356@nixpkgs.nixlore.dev> <77356.patch.7d14a45b5157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77356#discussion_r367489618
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/krop/default.nix b/pkgs/applications/graphics/krop/default.nix
> @@ -19,6 +19,11 @@ python3Packages.buildPythonApplication rec {
>      ghostscript
>    ];
>  
> +  nativeBuildInputs = [ qt5.wrapQtAppsHook ];
> +  makeWrapperArgs = [

It should not be necessary to set `makeWrapperArgs`, particularly because this should be the default value.
