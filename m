From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Various fetchcargo improvements
Date: Tue, 03 Dec 2019 16:23:41 +0000
Message-ID: <74863.rc353281277@nixpkgs.nixlore.dev>
In-Reply-To: <74863.rc353106978@nixpkgs.nixlore.dev>
References: <74863@nixpkgs.nixlore.dev> <74863.rc353106978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74863#discussion_r353281277
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/default.nix b/pkgs/build-support/rust/default.nix
> @@ -29,7 +30,7 @@ assert buildType == "release" || buildType == "debug";
>  let
>    cargoDeps = if cargoVendorDir == null
>      then fetchcargo {
> -        inherit name src srcs sourceRoot cargoUpdateHook;
> +        inherit name src srcs sourceRoot unpackPhase cargoUpdateHook;

It’s already called on the package itself because args to `buildRustPackage` are passed through to `stdenv`.
