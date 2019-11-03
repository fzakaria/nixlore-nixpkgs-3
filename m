From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxConfig: fix deps and cross-compiling behavior
Date: Sun, 03 Nov 2019 17:06:23 +0000
Message-ID: <72287.rc341862025@nixpkgs.nixlore.dev>
In-Reply-To: <72287.rc341861983@nixpkgs.nixlore.dev>
References: <72287@nixpkgs.nixlore.dev> <72287.rc341861983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72287#discussion_r341862025
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -16310,17 +16310,25 @@ in
> [...]
> -      '';
> -      installPhase = ''
> -        cp .config $out
> -      '';
> -    };
> +  linuxConfig = let
> +    kernelArch = stdenv.hostPlatform.kernelArch;
> +  in buildPackages.callPackage ({

/cc @Ericson2314
