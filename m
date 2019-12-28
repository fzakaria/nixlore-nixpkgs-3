From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] arrow-cpp: add pkgsStatic support
Date: Sat, 28 Dec 2019 18:31:30 +0000
Message-ID: <75798.rc361807851@nixpkgs.nixlore.dev>
In-Reply-To: <75798.patch.0a21b3223469@nixpkgs.nixlore.dev>
References: <75798@nixpkgs.nixlore.dev> <75798.patch.0a21b3223469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75798#discussion_r361807851
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/thrift/default.nix b/pkgs/development/libraries/thrift/default.nix
> @@ -11,27 +10,35 @@ stdenv.mkDerivation rec {
> [...]
> +    "-DOPENSSL_USE_STATIC_LIBS=ON"
> +  ];
> +
> +  doCheck = !static;
> +  checkPhase = stdenv.lib.optionalString (!static) ''
> +    export LD_LIBRARY_PATH=$LD_LIBRARY_PATH:$PWD/lib
> +  '' + ''
> +    ctest -E PythonTestSSLSocket

```
runHook preCheck

LD_LIBRARY_PATH=$LD_LIBRARY_PATH:$PWD/lib ctest -E PythonTestSSLSocket

runHook postCheck
```
