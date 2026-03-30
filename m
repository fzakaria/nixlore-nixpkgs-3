From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-cloud-cpp: 2.44.0 -> 3.15.0
Date: Mon, 30 Mar 2026 22:58:29 +0000
Message-ID: <492506.rc3012593531@nixpkgs.nixlore.dev>
In-Reply-To: <492506@nixpkgs.nixlore.dev>
References: <492506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492506#discussion_r3012593531
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260330225829.umNyy3eeNtK57TEmD6QWt4STvfzvscMQXIZoHdkWNDE@z>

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

Are there any implications of doing this? Like what if packages depending on this uses a different c++ standard version?
