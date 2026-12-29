From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] python3Packages.{langchain,langgraph,langsmith}: update and fixes
Date: Tue, 29 Dec 2026 17:10:57 +0000
Message-ID: <606194.rc5088747673@nixpkgs.nixlore.dev>
In-Reply-To: <606194.rc5048151796@nixpkgs.nixlore.dev>
References: <606194@nixpkgs.nixlore.dev> <606194.rc5048151796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606194#discussion_r5088747673
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229171057.ztLI2x6YrSC8QfkvjLH3Rh_9-3OoE7F63MkxcOn0ZKI@z>

> diff --git a/pkgs/by-name/gd/gdal/package.nix b/pkgs/by-name/gd/gdal/package.nix
> @@ -308,6 +308,8 @@ stdenv.mkDerivation (finalAttrs: {
>      "test_rda_download_queue"
>      # https://github.com/OSGeo/gdal/commit/fa0ac7544af837613e9831d4d2841dd6bf735e1f
>      "test_ogr_gpkg_arrow_stream_huge_array"
> +    # AssertionError: assert '4326\\ --' in '\nERROR ret code = -5'

`gdal` no longer builds after the `staging-next` merge due to `geos` failing to build.
