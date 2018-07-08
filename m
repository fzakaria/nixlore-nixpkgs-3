From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.dkimpy: 0.6.2 -> 0.8.1
Date: Sun, 08 Jul 2018 14:17:34 +0000
Message-ID: <43219.rc200842199@nixpkgs.nixlore.dev>
In-Reply-To: <43219.rc200841726@nixpkgs.nixlore.dev>
References: <43219@nixpkgs.nixlore.dev> <43219.rc200841726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43219#discussion_r200842199
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/authres/default.nix b/pkgs/development/python-modules/authres/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +let
> +  majorversion = "1.1";
> +  minorversion = "0";
> +in buildPythonPackage rec {
> +  pname = "authres";
> +  version = "${majorversion}.${minorversion}";
> +
> +  src = fetchurl {

And it will allow us to get rid of `majorversion` and `minorversion`.
