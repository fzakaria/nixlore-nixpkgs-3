From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Tebreak, minia, last, bx-python, python-lzo
Date: Thu, 19 Dec 2019 06:43:18 +0000
Message-ID: <75900.rc359706930@nixpkgs.nixlore.dev>
In-Reply-To: <75900.patch.4b3112f8a479@nixpkgs.nixlore.dev>
References: <75900@nixpkgs.nixlore.dev> <75900.patch.4b3112f8a479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75900#discussion_r359706930
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bx-python/default.nix b/pkgs/development/python-modules/bx-python/default.nix
> @@ -0,0 +1,37 @@
> +{ lib, fetchFromGitHub, buildPythonPackage, numpy, cython, zlib, six, python-lzo
> +, nose }:
> +
> +buildPythonPackage rec {
> +  pname = "bx-python";
> +  version = "0.8.6";
> +

only python2 interpreter is python2.7
```suggestion
  disabled = isPy27;

```
