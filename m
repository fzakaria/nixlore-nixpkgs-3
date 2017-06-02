From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] update colorama and related
Date: Fri, 02 Jun 2017 07:22:13 +0000
Message-ID: <26311.rc119795247@nixpkgs.nixlore.dev>
In-Reply-To: <26311.patch.11236d9baaa8@nixpkgs.nixlore.dev>
References: <26311@nixpkgs.nixlore.dev> <26311.patch.11236d9baaa8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26311#discussion_r119795247
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -3846,36 +3850,17 @@ in {
>      };
>    };
>  
> +  colorama = callPackage ../development/python-modules/colorama { };
>  
> -  colorama = buildPythonPackage rec {
> -    name = "colorama-${version}";
> +  colorama37 = self.colorama.overrideAttrs (old: rec {

- only a single version of a package in `pythonPackages`. If you really need another version, include it via a `let ... in` expression. Only if multiple packages need this extra version, we introduce it globally.
- when appending a version number, its supposed to be colorama_3_7 to avoid ambiguation.
