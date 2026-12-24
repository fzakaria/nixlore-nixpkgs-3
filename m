From: "autra" <autra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] python3Packages.{langchain,langgraph,langsmith}: update and fixes
Date: Thu, 24 Dec 2026 16:16:32 +0000
Message-ID: <606194.rc5048151796@nixpkgs.nixlore.dev>
In-Reply-To: <606194.r6498599717@nixpkgs.nixlore.dev>
References: <606194@nixpkgs.nixlore.dev> <606194.r6498599717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606194#discussion_r5048151796
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224161632.1mhzjYT2TEKBgq8dHqWUm1tbC7DtvRa-9aNWkNC21gs@z>

> diff --git a/pkgs/by-name/gd/gdal/package.nix b/pkgs/by-name/gd/gdal/package.nix
> @@ -308,6 +308,8 @@ stdenv.mkDerivation (finalAttrs: {
>      "test_rda_download_queue"
>      # https://github.com/OSGeo/gdal/commit/fa0ac7544af837613e9831d4d2841dd6bf735e1f
>      "test_ogr_gpkg_arrow_stream_huge_array"
> +    # AssertionError: assert '4326\\ --' in '\nERROR ret code = -5'

Well *this* is worrisome. At least this is worth investigating. Also, why is that included in this PR? I don't see any of the other package when executing `nix-store --query --requisites` on gdal's drv file.
