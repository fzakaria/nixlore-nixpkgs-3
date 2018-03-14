From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python27Packages.nevow: fix build, 0.14.2->0.14.3
Date: Wed, 14 Mar 2018 17:31:51 +0000
Message-ID: <36944.rc174545828@nixpkgs.nixlore.dev>
In-Reply-To: <36944.rc174544524@nixpkgs.nixlore.dev>
References: <36944@nixpkgs.nixlore.dev> <36944.rc174544524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36944#discussion_r174545828
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nevow/default.nix b/pkgs/development/python-modules/nevow/default.nix
> @@ -0,0 +1,44 @@
> +{ stdenv, buildPythonPackage, fetchPypi, isPy3k, twisted }:
> +
> +buildPythonPackage rec {
> +  name = "nevow-${version}";

I dropped that before  but then the package name is capitalized (it's capitalized on pypi). If we do that, it will be called python2.7-Nevow. Do we want that?
