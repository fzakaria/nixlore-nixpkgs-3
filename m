From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxConfig: fix deps and cross-compiling behavior
Date: Sun, 03 Nov 2019 17:05:33 +0000
Message-ID: <72287.rc341861983@nixpkgs.nixlore.dev>
In-Reply-To: <72287.patch.57a9ba010a9d@nixpkgs.nixlore.dev>
References: <72287@nixpkgs.nixlore.dev> <72287.patch.57a9ba010a9d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72287#discussion_r341861983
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

This looks wrong I think. We don't want to use buildPackage.callPackage, because you will have no access to buildInputs (even though none are needed here).
