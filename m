From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] Add papis: 0.5.0
Date: Mon, 08 Jan 2018 16:12:59 +0000
Message-ID: <32760.rc160184269@nixpkgs.nixlore.dev>
In-Reply-To: <32760.rc157376814@nixpkgs.nixlore.dev>
References: <32760@nixpkgs.nixlore.dev> <32760.rc157376814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32760#discussion_r160184269
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyparser/default.nix b/pkgs/development/python-modules/pyparser/default.nix
> @@ -0,0 +1,59 @@
> +{ buildPythonPackage, fetchPypi, fetchpatch, python, stdenv, python3Packages }:
> +
> +let
> +  # pyparser only builds with parse == 1.6.5
> +  parse = buildPythonPackage rec {

So how to do this then? We need this specific version (we have a more recent version in nixpkgs, but we need an older one for the papis package (see comment)).
