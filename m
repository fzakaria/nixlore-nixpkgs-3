From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.trezor: 0.11.3 -> 0.11.4 and pythonPackages.shamir-mnemonic: init at 0.1.0
Date: Wed, 31 Jul 2019 18:20:38 +0000
Message-ID: <65683.rc309365241@nixpkgs.nixlore.dev>
In-Reply-To: <65683.patch.68b647a3b6fc@nixpkgs.nixlore.dev>
References: <65683@nixpkgs.nixlore.dev> <65683.patch.68b647a3b6fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65683#discussion_r309365241
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/shamir-mnemonic/default.nix b/pkgs/development/python-modules/shamir-mnemonic/default.nix
> @@ -0,0 +1,20 @@
> +{ lib, fetchPypi, buildPythonPackage, click, colorama }:
> +
> +buildPythonPackage rec {
> +  pname = "shamir-mnemonic";
> +  version = "0.1.0";

You might want to disable this on Python 2, given it is on ``Python :: 3 :: Only``.
