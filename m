From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rtags: fix darwin build
Date: Sat, 05 Nov 2016 21:58:37 +0000
Message-ID: <20191.rc86674041@nixpkgs.nixlore.dev>
In-Reply-To: <20191.rc86669953@nixpkgs.nixlore.dev>
References: <20191@nixpkgs.nixlore.dev> <20191.rc86669953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20191#discussion_r86674041
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -5127,7 +5127,9 @@ in
>  
>    rgbds = callPackage ../development/compilers/rgbds { };
>  
> -  rtags = callPackage ../development/tools/rtags/default.nix {};
> +  rtags = callPackage ../development/tools/rtags/default.nix {
> +    inherit (darwin) apple_sdk;

The attributes exist on every platform, the derivations don't evaluate but that's fine if they are not used.
