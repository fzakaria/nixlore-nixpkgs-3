From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ocl-icd: 2.2.10 -> 2.2.12 and move to GitHub
Date: Wed, 03 Jul 2019 07:49:01 +0000
Message-ID: <64201.rc299819646@nixpkgs.nixlore.dev>
In-Reply-To: <64201.rc299819516@nixpkgs.nixlore.dev>
References: <64201@nixpkgs.nixlore.dev> <64201.rc299819516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64201#discussion_r299819646
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ocl-icd/default.nix b/pkgs/development/libraries/ocl-icd/default.nix
> @@ -1,21 +1,24 @@
> [...]
>  
> -  src = fetchurl {
> -    url = "https://forge.imag.fr/frs/download.php/810/${name}.tar.gz";
> -    sha256 = "0f14gpa13sdm0kzqv5yycp4pschbmi6n5fj7wl4ilspzsrqcgqr2";
> +  src = fetchFromGitHub {
> +    owner = "OCL-dev";
> +    repo = "ocl-icd";
> +    # Only doc changes since release version

Also I cannot believe it if the imports of this package have changed :smile:
