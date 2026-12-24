From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] python3Packages.{langchain,langgraph,langsmith}: update and fixes
Date: Thu, 24 Dec 2026 20:37:31 +0000
Message-ID: <606194.rc5050021978@nixpkgs.nixlore.dev>
In-Reply-To: <606194.rc5048151796@nixpkgs.nixlore.dev>
References: <606194@nixpkgs.nixlore.dev> <606194.rc5048151796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606194#discussion_r5050021978
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224203731.kVjkoaQ1nsRHaucWFE9mLiET8ztiMHoTxxfuNXC0c3I@z>

> diff --git a/pkgs/by-name/gd/gdal/package.nix b/pkgs/by-name/gd/gdal/package.nix
> @@ -308,6 +308,8 @@ stdenv.mkDerivation (finalAttrs: {
>      "test_rda_download_queue"
>      # https://github.com/OSGeo/gdal/commit/fa0ac7544af837613e9831d4d2841dd6bf735e1f
>      "test_ogr_gpkg_arrow_stream_huge_array"
> +    # AssertionError: assert '4326\\ --' in '\nERROR ret code = -5'

It was failing in `nixpkgs-review` on Darwin.
