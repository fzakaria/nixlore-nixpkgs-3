From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] Rust cross compilation
Date: Wed, 28 Nov 2018 23:11:26 +0000
Message-ID: <50866.rc237298457@nixpkgs.nixlore.dev>
In-Reply-To: <50866.patch.bceda586eb83@nixpkgs.nixlore.dev>
References: <50866@nixpkgs.nixlore.dev> <50866.patch.bceda586eb83@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50866#discussion_r237298457
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/default.nix b/pkgs/build-support/rust/default.nix
> @@ -36,21 +37,22 @@ let
>        cargoDepsCopy="$sourceRoot/${cargoVendorDir}"
>      '';
>  
> +  hostCC="${buildPackages.stdenv.cc}/bin/${buildPackages.stdenv.cc.targetPrefix}cc";
> +  hostCXX="${buildPackages.stdenv.cc}/bin/${buildPackages.stdenv.cc.targetPrefix}cxx";
> +  targetCC="${stdenv.cc.targetPrefix}cc";
> +  targetCXX="${stdenv.cc.targetPrefix}cxx";

These should have "build" and "host" in their name, not "host" and "target".
