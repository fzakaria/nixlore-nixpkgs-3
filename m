From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] home-assistant: add multiple dependencies
Date: Thu, 01 Mar 2018 08:08:32 +0000
Message-ID: <36108.rc171485406@nixpkgs.nixlore.dev>
In-Reply-To: <36108.patch.4af9a88107bb@nixpkgs.nixlore.dev>
References: <36108@nixpkgs.nixlore.dev> <36108.patch.4af9a88107bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36108#discussion_r171485406
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/yahooweather/default.nix b/pkgs/development/python-modules/yahooweather/default.nix
> @@ -0,0 +1,18 @@
> +{ lib, buildPythonPackage, fetchPypi }:
> +
> +buildPythonPackage rec {
> +  pname = "yahooweather";
> +  version = "0.10";
> +

This probably needs to be disabled for Python 2 as well: https://github.com/pvizeli/yahooweather/blob/master/setup.py#L27
