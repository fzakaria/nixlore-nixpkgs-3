From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add pythonPackages.immutables, pythonPackages.contextvars
Date: Thu, 10 May 2018 17:23:45 +0000
Message-ID: <40189.rc187398756@nixpkgs.nixlore.dev>
In-Reply-To: <40189.patch.5862c6835a32@nixpkgs.nixlore.dev>
References: <40189@nixpkgs.nixlore.dev> <40189.patch.5862c6835a32@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40189#discussion_r187398756
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/immutables/default.nix b/pkgs/development/python-modules/immutables/default.nix
> @@ -0,0 +1,19 @@
> +{ lib, buildPythonPackage, fetchPypi, pythonOlder }:
> +
> +buildPythonPackage rec {
> +  pname = "immutables";
> +  version = "0.5";
> +  disabled = pythonOlder "3.6";

This should be `pythonOlder "3.5"`:

> immutables requires Python 3.5+
