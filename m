From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.sip: make sip-module name overridable
Date: Thu, 27 Dec 2018 04:56:49 +0000
Message-ID: <52956.rc244082770@nixpkgs.nixlore.dev>
In-Reply-To: <52956.patch.bf1a563af0aa@nixpkgs.nixlore.dev>
References: <52956@nixpkgs.nixlore.dev> <52956.patch.bf1a563af0aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52956#discussion_r244082770
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sip/default.nix b/pkgs/development/python-modules/sip/default.nix
> @@ -1,20 +1,20 @@
> -{ lib, fetchurl, buildPythonPackage, python, isPyPy }:
> +{ lib, fetchurl, buildPythonPackage, python, isPyPy, sip-module ? "sip" }:
>  
>  buildPythonPackage rec {
> -  pname = "sip";
> +  name = "${sip-module}-${version}";

```suggestion
  pname = sip-module;
```
