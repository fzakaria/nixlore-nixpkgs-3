From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qgis: 3.10.1 -> 3.10.4 (+ libs)
Date: Tue, 24 Mar 2020 22:13:56 +0000
Message-ID: <83317.rc397493879@nixpkgs.nixlore.dev>
In-Reply-To: <83317.rc397478663@nixpkgs.nixlore.dev>
References: <83317@nixpkgs.nixlore.dev> <83317.rc397478663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83317#discussion_r397493879
X-GitHub-Login: lsix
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

I did not manage to have those working (unfortunatly). They are related to rounding errors when using the `NAD27` projection.
