From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] paperless: add package and service
Date: Thu, 30 Aug 2018 21:46:51 +0000
Message-ID: <44086.rc214191160@nixpkgs.nixlore.dev>
In-Reply-To: <44086.patch.72aec3e01c8f@nixpkgs.nixlore.dev>
References: <44086@nixpkgs.nixlore.dev> <44086.patch.72aec3e01c8f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44086#discussion_r214191160
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/langdetect/default.nix b/pkgs/development/python-modules/langdetect/default.nix
> @@ -0,0 +1,21 @@
> +{ lib, buildPythonPackage, fetchurl, six }:
> +
> +buildPythonPackage rec {
> +  pname = "langdetect";
> +  version = "1.0.7";
> +
> +  # Although langdetect is hosted on PyPI, none of the canonical PyPI mirror URLs
> +  # (like https://pypi.io/packages/source/l/langdetect/langdetect-1.0.7.tar.gz) are working

You have to use `extension = "zip"`.
