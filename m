From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] Rust cross compilation
Date: Thu, 29 Nov 2018 23:33:50 +0000
Message-ID: <50866.rc237699607@nixpkgs.nixlore.dev>
In-Reply-To: <50866.rc237680999@nixpkgs.nixlore.dev>
References: <50866@nixpkgs.nixlore.dev> <50866.rc237680999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50866#discussion_r237699607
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

Here too? https://github.com/NixOS/nixpkgs/pull/50835/files#diff-036410e9211b4336186fc613f7200b12R13026
