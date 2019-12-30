From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] arrow-cpp: add pkgsStatic support
Date: Mon, 30 Dec 2019 00:48:54 +0000
Message-ID: <75798.rc361882092@nixpkgs.nixlore.dev>
In-Reply-To: <75798.patch.0a21b3223469@nixpkgs.nixlore.dev>
References: <75798@nixpkgs.nixlore.dev> <75798.patch.0a21b3223469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75798#discussion_r361882092
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/thrift/default.nix b/pkgs/development/libraries/thrift/default.nix
> @@ -11,27 +10,35 @@ stdenv.mkDerivation rec {
> [...]
> +    # `boost::unit_test::unit_test_main(bool (*)(), int, char**)'
> +    "-DBUILD_TESTING:BOOL=${if static then "OFF" else "ON"}"
> +  ] ++ stdenv.lib.optionals static [
> +    "-DWITH_STATIC_LIB:BOOL=ON"
> +    "-DOPENSSL_USE_STATIC_LIBS=ON"
> +  ];
> +
> +  doCheck = !static;

Some tests fail on ofborg.
x86_64-linux: StressTest, StressTestNonBlocking
aarch64-linux: StressTestConcurrent, StressTestNonBlocking
All with the same error "Could not bind: Address already in use"
I suspect we might need to set `enableParallelChecking = false`.
