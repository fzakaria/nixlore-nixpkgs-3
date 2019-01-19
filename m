From: "andrew-d" <andrew-d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.m2crypto: fix build with libressl
Date: Sat, 19 Jan 2019 23:07:23 +0000
Message-ID: <53537.rc249260218@nixpkgs.nixlore.dev>
In-Reply-To: <53537.rc247418745@nixpkgs.nixlore.dev>
References: <53537@nixpkgs.nixlore.dev> <53537.rc247418745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53537#discussion_r249260218
X-GitHub-Login: andrew-d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/m2crypto/default.nix b/pkgs/development/python-modules/m2crypto/default.nix
> @@ -16,6 +17,14 @@ buildPythonPackage rec {
>      sha256 = "a1b2751cdadc6afac3df8a5799676b7b7c67a6ad144bb62d38563062e7cd3fc6";
>    };
>  
> +  patches = [
> +    (fetchpatch {
> +      url = "https://github.com/void-linux/void-packages/raw/7946d12eb3d815e5ecd4578f1a6133d948694370/srcpkgs/python-M2Crypto/patches/libressl.patch";

@FRidh - No; the latest version [on `master`](https://github.com/mcepl/M2Crypto/blob/master/SWIG/_bio.i#L296-L299) does not contain anything referencing libressl.
