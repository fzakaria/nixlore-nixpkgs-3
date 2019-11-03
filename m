From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxConfig: fix deps and cross-compiling behavior
Date: Sun, 03 Nov 2019 18:38:34 +0000
Message-ID: <72287.rc341865664@nixpkgs.nixlore.dev>
In-Reply-To: <72287.rc341861983@nixpkgs.nixlore.dev>
References: <72287@nixpkgs.nixlore.dev> <72287.rc341861983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72287#discussion_r341865664
X-GitHub-Login: Ericson2314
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

Yes this is wrong. My guess is you want `stdenvNoCC` + `depsBuildBuild = [ buildPackages.stdenv.cc ];` + `HOST_CC = ..` See how linux-headers does it.
