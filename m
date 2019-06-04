From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkl: fix install_name on Darwin
Date: Tue, 04 Jun 2019 16:07:23 +0000
Message-ID: <57947.rc290377088@nixpkgs.nixlore.dev>
In-Reply-To: <57947.patch.fb883a58df70@nixpkgs.nixlore.dev>
References: <57947@nixpkgs.nixlore.dev> <57947.patch.fb883a58df70@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57947#discussion_r290377088
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/mkl/default.nix b/pkgs/development/libraries/science/math/mkl/default.nix
> @@ -1,9 +1,9 @@
> -{ stdenvNoCC, writeText, fetchurl, rpmextract, undmg }:
> +{ stdenvNoCC, writeText, fetchurl, rpmextract, undmg, darwin }:
>  /*
>    For details on using mkl as a blas provider for python packages such as numpy,
>    numexpr, scipy, etc., see the Python section of the NixPkgs manual.
>  */
> -stdenvNoCC.mkDerivation rec {
> +stdenvNoCC.mkDerivation ( rec {

```suggestion
stdenvNoCC.mkDerivation (rec {
```
