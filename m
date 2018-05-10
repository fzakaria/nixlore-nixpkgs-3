From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add pythonPackages.immutables, pythonPackages.contextvars
Date: Thu, 10 May 2018 17:22:36 +0000
Message-ID: <40189.rc187398459@nixpkgs.nixlore.dev>
In-Reply-To: <40189.patch.1bfa8c294c60@nixpkgs.nixlore.dev>
References: <40189@nixpkgs.nixlore.dev> <40189.patch.1bfa8c294c60@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40189#discussion_r187398459
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/contextvars/default.nix b/pkgs/development/python-modules/contextvars/default.nix
> @@ -0,0 +1,21 @@
> +{ lib, buildPythonPackage, fetchPypi, pythonOlder, immutables }:
> +
> +buildPythonPackage rec {
> +  pname = "contextvars";
> +  version = "2.2";
> +  disabled = pythonOlder "3.6";

This is a

> backport of Python 3.7 contextvars module (see PEP 567) for Python 3.6

and should therefore be disabled for any version other than 3.6.
