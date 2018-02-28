From: "makefu" <makefu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] move python packages owned by makefu into separate folders in python-modules
Date: Wed, 28 Feb 2018 07:24:35 +0000
Message-ID: <35842.rc171159989@nixpkgs.nixlore.dev>
In-Reply-To: <35842.rc171091818@nixpkgs.nixlore.dev>
References: <35842@nixpkgs.nixlore.dev> <35842.rc171091818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35842#discussion_r171159989
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/d2to1/default.nix b/pkgs/development/python-modules/d2to1/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +, fetchPypi
> +, nose
> +}:
> +buildPythonPackage rec {
> +  pname = "d2to1";
> +  version = "0.2.11";
> +
> +  checkInputs = [ nose ];

it seems that only the github sources contain tests (not the pypi release). however tests fail on 0.2.11, i will also bump the version in a separate commit.
