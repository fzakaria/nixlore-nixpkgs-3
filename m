From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cc-wrapper: improve response file parsing speed
Date: Sat, 01 Jul 2017 20:00:06 +0000
Message-ID: <26974.rc125168164@nixpkgs.nixlore.dev>
In-Reply-To: <26974.patch.2bc7b4e13407@nixpkgs.nixlore.dev>
References: <26974@nixpkgs.nixlore.dev> <26974.patch.2bc7b4e13407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26974#discussion_r125168164
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
> @@ -120,6 +120,17 @@ let
> [...]
>      else "";
>  
> +  parseResponseFile = if buildPackages.stdenv.cc or null != null && buildPackages.stdenv.cc != "/dev/null"
> +  then buildPackages.stdenv.mkDerivation {
> +    name = "parse-response-file";
> +    src = ./parseResponseFile.c;
> +    buildCommand = ''
> +      # Make sure the output file doesn't refer to the input nix path

What do you mean? Why not `"$CC" -o "$out" "$src"`?
