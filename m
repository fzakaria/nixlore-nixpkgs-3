From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python-telegram-bot: init at 9.0.0
Date: Fri, 19 Jan 2018 10:30:14 +0000
Message-ID: <34015.rc162587018@nixpkgs.nixlore.dev>
In-Reply-To: <34015.patch.7a82c83c63e7@nixpkgs.nixlore.dev>
References: <34015@nixpkgs.nixlore.dev> <34015.patch.7a82c83c63e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34015#discussion_r162587018
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-telegram-bot/default.nix b/pkgs/development/python-modules/python-telegram-bot/default.nix
> @@ -0,0 +1,22 @@
> +{ stdenv, fetchPypi, buildPythonPackage, isPy3k, certifi, future }:
> +
> +buildPythonPackage rec {
> +  pname = "python-telegram-bot";
> +  version = "9.0.0";
> +  name = "${pname}-${version}";

No need for `name`. Will be derived from `pname` and `version`.
