From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qgis: 3.10.1 -> 3.10.4 (+ libs)
Date: Tue, 24 Mar 2020 21:41:25 +0000
Message-ID: <83317.rc397478663@nixpkgs.nixlore.dev>
In-Reply-To: <83317.patch.da164cbba598@nixpkgs.nixlore.dev>
References: <83317@nixpkgs.nixlore.dev> <83317.patch.da164cbba598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83317#discussion_r397478663
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyproj/default.nix b/pkgs/development/python-modules/pyproj/default.nix
> @@ -38,6 +41,9 @@ buildPythonPackage rec {
>    checkPhase = ''
>      pytest . -k 'not alternative_grid_name \
>                   and not transform_wgs84_to_alaska \
> +                 and not transformer_group__unavailable \
> +                 and not transform_group__missing_best \
> +                 and not datum \

I guess there's no feasible way to get these tests working instead of not running them?
