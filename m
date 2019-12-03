From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Various fetchcargo improvements
Date: Tue, 03 Dec 2019 10:49:36 +0000
Message-ID: <74863.rc353106978@nixpkgs.nixlore.dev>
In-Reply-To: <74863.patch.d3f97773c0b1@nixpkgs.nixlore.dev>
References: <74863@nixpkgs.nixlore.dev> <74863.patch.d3f97773c0b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74863#discussion_r353106978
X-GitHub-Login: Mic92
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

It's just a bit counter-intuitive that `unpackPhase` is executed on the `-vendor` derivation and not on the package itself. Should it be called on both?
