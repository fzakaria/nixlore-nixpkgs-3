From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python27Packages.nevow: fix build, 0.14.2->0.14.3
Date: Wed, 14 Mar 2018 17:35:15 +0000
Message-ID: <36944.rc174547014@nixpkgs.nixlore.dev>
In-Reply-To: <36944.rc174544524@nixpkgs.nixlore.dev>
References: <36944@nixpkgs.nixlore.dev> <36944.rc174544524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36944#discussion_r174547014
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nevow/default.nix b/pkgs/development/python-modules/nevow/default.nix
> @@ -0,0 +1,44 @@
> +{ stdenv, buildPythonPackage, fetchPypi, isPy3k, twisted }:
> +
> +buildPythonPackage rec {
> +  name = "nevow-${version}";

Yes we do. It isn't relevant anyway. The advantage of not having `name` is that we can easily override the version.
