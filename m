From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-cloud-cpp: 2.44.0 -> 3.15.0
Date: Tue, 07 Apr 2026 13:53:58 +0000
Message-ID: <492506.rc3045473257@nixpkgs.nixlore.dev>
In-Reply-To: <492506.rc3012593531@nixpkgs.nixlore.dev>
References: <492506@nixpkgs.nixlore.dev> <492506.rc3012593531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492506#discussion_r3045473257
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260407135358.hhBVQ6X2jlFo0tmHTxWnM896sP9vJaOVPtvXqKl5Rpg@z>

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

I think there are and I would stick to the defaults if possible; see also https://github.com/NixOS/nixpkgs/pull/500088#issuecomment-4111589788.

As far as I understand, OTEL provides "nostd" types, e.g. `opentelemetry::nostd::shared_ptr` ([source](https://github.com/open-telemetry/opentelemetry-cpp/blob/main/api/include/opentelemetry/nostd/shared_ptr.h)). These types are provided by OTEL, changing WITH_STL influences compile flags needed to use OTEL in downstream projects. For example the pkg-config and CMake files add `-DOPENTELEMETRY_STL_VERSION=2020 -DOPENTELEMETRY_ABI_VERSION_NO=1`. The former switches the shared_ptr type from the OTEL-provided implementation to a type alias ([source](https://github.com/open-telemetry/opentelemetry-cpp/blob/main/api/include/opentelemetry/std/shared_ptr.h)) of `std::shared_ptr`. There are not only older (C++11) types like `shared_ptr` but also `span` (C++20).

So WITH_STL and cxx standard affect the OTEL ABI and all downstream projects must pass the right compiler flags (e.g. via the pc file) and build with the cxx standard or newer. But not all projects may already build with C++20 or may have pinned an older standard, and I suspect they would fail with e.g. undefined `std::span` (in the type alias for `opentelemetry::nostd::span`).
