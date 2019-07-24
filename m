From: "stites" <stites@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pytorch: 1.0.0 -> 1.2.0
Date: Wed, 24 Jul 2019 21:47:51 +0000
Message-ID: <65041.rc307036080@nixpkgs.nixlore.dev>
In-Reply-To: <65041.rc306996731@nixpkgs.nixlore.dev>
References: <65041@nixpkgs.nixlore.dev> <65041.rc306996731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65041#discussion_r307036080
X-GitHub-Login: stites
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytorch/default.nix b/pkgs/development/python-modules/pytorch/default.nix
> @@ -72,6 +67,12 @@ in buildPythonPackage rec {
>    PYTORCH_BUILD_VERSION = version;
>    PYTORCH_BUILD_NUMBER = 0;
>  
> +  USE_FBGEMM = 0; # this can't build because of CMAKE downloads
> +  USE_MKLDNN = 0; # mkl with cuda is broken

I missed the workaround at https://github.com/NixOS/nixpkgs/blob/fb76f093c9ab204fbec9dc9c56cb9b4a81f43bc7/pkgs/development/python-modules/pytorch/default.nix#L79

I'll be adding a `mklSupport ? false` which will swap out the numpy BLAS implementation so that this is more explicit. The working code is similar to `my_magma`:

```
  my_numpy = if mklSupport && numpy.blasImplementation != "mkl" then numpy.override { blas = mkl; } else numpy;
```
