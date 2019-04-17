From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Initial WebAssembly/WASI cross-compilation support
Date: Wed, 17 Apr 2019 17:05:29 +0000
Message-ID: <56555.rc276343419@nixpkgs.nixlore.dev>
In-Reply-To: <56555.rc276075891@nixpkgs.nixlore.dev>
References: <56555@nixpkgs.nixlore.dev> <56555.rc276075891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56555#discussion_r276343419
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
> @@ -299,6 +299,12 @@ stdenv.mkDerivation {
>        hardening_unsupported_flags+=" stackprotector fortify pie pic"
>      ''
>  
> +    + optionalString targetPlatform.isWasm ''
> +      hardening_unsupported_flags+=" stackprotector fortify pie pic"

@matthewbauer Just like unwinding they all probably make no sense for WASM.
