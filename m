From: "progval" <progval@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rust: bootstrap from source
Date: Sun, 19 Apr 2020 12:24:21 +0000
Message-ID: <85542.rc410892716@nixpkgs.nixlore.dev>
In-Reply-To: <85542.rc410874419@nixpkgs.nixlore.dev>
References: <85542@nixpkgs.nixlore.dev> <85542.rc410874419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85542#discussion_r410892716
X-GitHub-Login: progval
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/rustc.nix b/pkgs/development/compilers/rust/rustc.nix
> @@ -1,25 +1,26 @@
> [...]
> +, preConfigure ? null
>  }:
>  
>  let
>    inherit (stdenv.lib) optionals optional optionalString;
>    inherit (darwin.apple_sdk.frameworks) Security;
>  
> -  llvmSharedForBuild = pkgsBuildBuild.llvm_9.override { enableSharedLibraries = true; };

https://gist.github.com/ProgVal/da945eab4ec04f55123411b4063de001

It's a pattern I noticed these files already use (`selectRustPackage`)
