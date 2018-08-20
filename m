From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] buildRustPackage: optionally use vendor config from cargo-vendor
Date: Mon, 20 Aug 2018 19:39:38 +0000
Message-ID: <45402.rc211383115@nixpkgs.nixlore.dev>
In-Reply-To: <45402.patch.fce06a701e21@nixpkgs.nixlore.dev>
References: <45402@nixpkgs.nixlore.dev> <45402.patch.fce06a701e21@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45402#discussion_r211383115
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/fetchcargo.nix b/pkgs/build-support/rust/fetchcargo.nix
> @@ -23,9 +23,11 @@ stdenv.mkDerivation {
>  
>      ${cargoUpdateHook}
>  
> -    cargo vendor
> +    mkdir $out
> +    cargo vendor > $out/config

this file contains the full path to `./vendor` iirc which is a build impurity. So I think another sed like line 66 of pkgs/build-support/rust/default.nix is necessary to ensure this is really a fixed output derivation.
Also (nitpick) you can use the syntax `cargo vendor $out/vendor > $out/config` to spare a copy.
