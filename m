From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildRustCrateTests: Fix link order test on darwin
Date: Sat, 28 Mar 2020 20:05:17 +0000
Message-ID: <83616.rc399703831@nixpkgs.nixlore.dev>
In-Reply-To: <83616.patch.c8de31baa6d8@nixpkgs.nixlore.dev>
References: <83616@nixpkgs.nixlore.dev> <83616.patch.c8de31baa6d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83616#discussion_r399703831
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/build-rust-crate/test/default.nix b/pkgs/build-support/rust/build-rust-crate/test/default.nix
> @@ -284,12 +293,16 @@ let
> [...]
>                name = "${name}-src.c";
>                inherit text;
> -            }}
> +            };
> +          in runCommandCC name {} ''
> +            mkdir -p $out/lib
> +            cc -shared \
> +              ${lib.optionalString stdenv.isDarwin "-undefined dynamic_lookup"} \

I was part of that debugging session - surprisingly, it worked with a linux clang (which is why this probes for `stdenv.isDarwin` and not `stdenv.cc.isClang`.
Maybe we want to drop a comment about that in this file, for posterity.
