From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] Rust cross compilation
Date: Thu, 21 Feb 2019 01:41:02 +0000
Message-ID: <50866.rc258750199@nixpkgs.nixlore.dev>
In-Reply-To: <50866.patch.bceda586eb83@nixpkgs.nixlore.dev>
References: <50866@nixpkgs.nixlore.dev> <50866.patch.bceda586eb83@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50866#discussion_r258750199
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/default.nix b/pkgs/build-support/rust/default.nix
> @@ -36,21 +37,22 @@ let
>        cargoDepsCopy="$sourceRoot/${cargoVendorDir}"
>      '';
>  
> +  ccForBuild="${buildPackages.stdenv.cc}/bin/${buildPackages.stdenv.cc.targetPrefix}cc";

The build cc is almost never prefixed. I suppose there could be some weird case where it needs to be though.
