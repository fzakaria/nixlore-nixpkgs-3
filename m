From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cc-wrapper: improve response file parsing speed
Date: Sun, 02 Jul 2017 00:34:08 +0000
Message-ID: <26974.rc125171457@nixpkgs.nixlore.dev>
In-Reply-To: <26974.rc125168164@nixpkgs.nixlore.dev>
References: <26974@nixpkgs.nixlore.dev> <26974.rc125168164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26974#discussion_r125171457
X-GitHub-Login: Ericson2314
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

We got a runtime dependency on the source file, probably because `__FILE__` in the assert expansion.
