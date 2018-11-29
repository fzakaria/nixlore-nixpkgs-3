From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] Rust cross compilation
Date: Thu, 29 Nov 2018 22:12:54 +0000
Message-ID: <50866.rc237679170@nixpkgs.nixlore.dev>
In-Reply-To: <50866.patch.bceda586eb83@nixpkgs.nixlore.dev>
References: <50866@nixpkgs.nixlore.dev> <50866.patch.bceda586eb83@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50866#discussion_r237679170
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/default.nix b/pkgs/build-support/rust/default.nix
> @@ -36,21 +37,22 @@ let
> [...]
> +
>  in stdenv.mkDerivation (args // {
>    inherit cargoDeps;
>  
>    patchRegistryDeps = ./patch-registry-deps;
>  
> -  buildInputs = [ cacert git cargo rustc ] ++ buildInputs;
> +  nativeBuildInputs = [ cargo rustc git cacert ] ++ nativeBuildInputs;

Note these would be `buildPackges.cargo` `buildPackages.rustc`, etc, due to splicing black magic.
