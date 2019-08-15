From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildRustPackage: support cross-compilation to x86_64-pc-mingw32
Date: Thu, 15 Aug 2019 08:49:42 +0000
Message-ID: <66613.rc314224068@nixpkgs.nixlore.dev>
In-Reply-To: <66613.rc314169870@nixpkgs.nixlore.dev>
References: <66613@nixpkgs.nixlore.dev> <66613.rc314169870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66613#discussion_r314224068
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/default.nix b/pkgs/build-support/rust/default.nix
> @@ -41,18 +41,25 @@ let
> [...]
>    inherit cargoDeps;
>  
>    patchRegistryDeps = ./patch-registry-deps;
>  
> -  nativeBuildInputs = [ cargo rustc git cacert ] ++ nativeBuildInputs;
> -  inherit buildInputs;
> +  nativeBuildInputs = nativeBuildInputs ++ [ cacert git cargo rustc ];
> +  buildInputs = buildInputs ++ stdenv.lib.optional (nixConfig == "x86_64-pc-mingw32") windows.pthreads;

Changed to `stdenv.hostPlatform.isMinGW`, thanks! `pthreads` is unlikely to be a dependency in MSVC builds.
