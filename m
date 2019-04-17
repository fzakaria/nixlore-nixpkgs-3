From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Initial WebAssembly/WASI cross-compilation support
Date: Wed, 17 Apr 2019 03:49:03 +0000
Message-ID: <56555.rc276070183@nixpkgs.nixlore.dev>
In-Reply-To: <56555.patch.1a7a96a093c8@nixpkgs.nixlore.dev>
References: <56555@nixpkgs.nixlore.dev> <56555.patch.1a7a96a093c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56555#discussion_r276070183
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/default.nix b/pkgs/stdenv/generic/default.nix
> @@ -91,6 +91,9 @@ let
>        '' + lib.optionalString hostPlatform.isDarwin ''
>          export NIX_DONT_SET_RPATH=1
>          export NIX_NO_SELF_RPATH=1
> +      '' + lib.optionalString (hostPlatform.parsed.kernel.execFormat != lib.systems.parse.execFormats.elf && hostPlatform.parsed.kernel.execFormat != lib.systems.parse.execFormats.macho) ''
> +        export NIX_DONT_SET_RPATH=1
> +        export NIX_NO_SELF_RPATH=1

Why do you duplicate this and not just extend the condition?
