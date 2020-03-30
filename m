From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.tensorflow: fix for bazel settings for intel mkl, dnnl
Date: Mon, 30 Mar 2020 14:48:21 +0000
Message-ID: <69454.rc400251937@nixpkgs.nixlore.dev>
In-Reply-To: <69454.rc400244286@nixpkgs.nixlore.dev>
References: <69454@nixpkgs.nixlore.dev> <69454.rc400244286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69454#discussion_r400251937
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tensorflow/default.nix b/pkgs/development/python-modules/tensorflow/default.nix
> @@ -144,6 +147,7 @@ let
>  
>      buildInputs = [
>        jemalloc
> +      (if mklSupport then mkl else openblas)

```suggestion
      (if mklSupport then mkl else null)
```
