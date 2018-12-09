From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] Rust cross compilation
Date: Sun, 09 Dec 2018 14:56:46 +0000
Message-ID: <50866.rc240040180@nixpkgs.nixlore.dev>
In-Reply-To: <50866.rc237680999@nixpkgs.nixlore.dev>
References: <50866@nixpkgs.nixlore.dev> <50866.rc237680999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50866#discussion_r240040180
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -7372,14 +7372,22 @@ with pkgs;
>      inherit (darwin) apple_sdk;
>    };
>  
> -  # For beta and nightly releases use the nixpkgs-mozilla overlay
> -  rust = callPackage ../development/compilers/rust ({
> -    inherit (darwin.apple_sdk.frameworks) CoreFoundation Security;
> +  rustBootstrap = recurseIntoAttrs (makeRustPlatform (callPackage

What is the practical difference of doing so?
