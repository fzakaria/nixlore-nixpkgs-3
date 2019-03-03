From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Sage python upgrade fixes
Date: Sun, 03 Mar 2019 12:29:08 +0000
Message-ID: <56781.rc261864925@nixpkgs.nixlore.dev>
In-Reply-To: <56781.patch.c6e4e1dbdffd@nixpkgs.nixlore.dev>
References: <56781@nixpkgs.nixlore.dev> <56781.patch.c6e4e1dbdffd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56781#discussion_r261864925
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rpy2/default.nix b/pkgs/development/python-modules/rpy2/default.nix
> @@ -58,6 +58,10 @@ buildPythonPackage rec {
>        tidyr
>      ]) ++ extraRPackages ++ rWrapper.recommendedPackages;
>  
> +    nativeBuildInputs = [
> +      R # needed at setup time to detect R_HOME (alternatively set R_HOME explicitly)

@matthewbauer what is the right way to do this? This is probably wrong right? It would pick up the build `R` and not be able to find it at runtime.
