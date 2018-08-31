From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] buildRustPackage: optionally use vendor config from cargo-vendor
Date: Fri, 31 Aug 2018 23:23:14 +0000
Message-ID: <45402.rc214494250@nixpkgs.nixlore.dev>
In-Reply-To: <45402.rc211383115@nixpkgs.nixlore.dev>
References: <45402@nixpkgs.nixlore.dev> <45402.rc211383115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45402#discussion_r214494250
X-GitHub-Login: erictapen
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

thanks for the hints! I changed it in #45889
