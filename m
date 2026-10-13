From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-cloud-cpp: 2.44.0 -> 3.15.0
Date: Tue, 13 Oct 2026 07:00:25 +0000
Message-ID: <492506.rc4255646273@nixpkgs.nixlore.dev>
In-Reply-To: <492506.rc3012593531@nixpkgs.nixlore.dev>
References: <492506@nixpkgs.nixlore.dev> <492506.rc3012593531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492506#discussion_r4255646273
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261013070025.I9n2QTrD7FkShChwzD46ZZ8lp5bLcQPuygWwwK1lvg0@z>

> diff --git a/pkgs/by-name/op/opentelemetry-cpp/package.nix b/pkgs/by-name/op/opentelemetry-cpp/package.nix
> @@ -74,10 +73,8 @@ stdenv.mkDerivation (finalAttrs: {
>      (lib.cmakeBool "WITH_ELASTICSEARCH" enableElasticSearch)
>      (lib.cmakeBool "WITH_ZIPKIN" enableZipkin)
>      (lib.cmakeFeature "OTELCPP_PROTO_PATH" "${opentelemetry-proto}")
> -  ]
> -  ++ lib.optionals (cxxStandard != null) [
> -    (lib.cmakeFeature "CMAKE_CXX_STANDARD" cxxStandard)
> -    (lib.cmakeFeature "WITH_STL" "CXX${cxxStandard}")
> +    (lib.cmakeFeature "CMAKE_CXX_STANDARD" "20")

I changed my mind on this one. But instead of removing the `cxxStandard` option entirely, I propose to change the default to `"20"`. No downstream project in nixpkgs is incompatible with C++20. Projects outside nixpkgs that still need the old behaviour can set `cxxStandard = null` or an older standard. See #573511.
