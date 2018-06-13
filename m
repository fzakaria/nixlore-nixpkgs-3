From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.cmd2: 0.8.0 -> 0.9.1
Date: Wed, 13 Jun 2018 22:35:34 +0000
Message-ID: <41934.rc195256784@nixpkgs.nixlore.dev>
In-Reply-To: <41934.patch.d62a3558843d@nixpkgs.nixlore.dev>
References: <41934@nixpkgs.nixlore.dev> <41934.patch.d62a3558843d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41934#discussion_r195256784
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/wcwidth/default.nix b/pkgs/development/python-modules/wcwidth/default.nix
> @@ -0,0 +1,26 @@
> +{ stdenv, fetchurl, buildPythonPackage }:
> +
> +buildPythonPackage rec {
> +    name = "wcwidth-${version}";
> +    version = "0.1.7";
> +
> +    src = fetchurl {
> +      url = "mirror://pypi/w/wcwidth/${name}.tar.gz";

fetchPypi instead of fetchurl
