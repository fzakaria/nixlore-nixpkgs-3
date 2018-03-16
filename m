From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] arrow-cpp: init at 0.8.0
Date: Fri, 16 Mar 2018 23:44:10 +0000
Message-ID: <37196.rc175237464@nixpkgs.nixlore.dev>
In-Reply-To: <37196.rc175236420@nixpkgs.nixlore.dev>
References: <37196@nixpkgs.nixlore.dev> <37196.rc175236420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37196#discussion_r175237464
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/arrow-cpp/default.nix b/pkgs/development/libraries/arrow-cpp/default.nix
> @@ -0,0 +1,39 @@
> +{ stdenv, symlinkJoin, fetchurl, boost, brotli, cmake, flatbuffers, gtest, gflags, lz4, rapidjson, snappy, zlib, zstd }:
> +
> +stdenv.mkDerivation rec {
> +  name = "arrow-cpp-${version}";
> +  version = "0.8.0";
> +
> +  src = fetchurl {
> +    url = "http://apache.mesi.com.ar/arrow/arrow-${version}/apache-arrow-${version}.tar.gz";

changed to use ```mirror://```
