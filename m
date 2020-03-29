From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python27Packages.application: 2.7.0 -> 2.8.0 and fix build; python27Packages.python-otr: mark as broken
Date: Sun, 29 Mar 2020 22:55:54 +0000
Message-ID: <83720.rc399866344@nixpkgs.nixlore.dev>
In-Reply-To: <83720.patch.2c5fe63fbe31@nixpkgs.nixlore.dev>
References: <83720@nixpkgs.nixlore.dev> <83720.patch.2c5fe63fbe31@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83720#discussion_r399866344
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/application/default.nix b/pkgs/development/python-modules/application/default.nix
> @@ -1,21 +1,26 @@
> -{ lib, buildPythonPackage, fetchdarcs, zope_interface, isPy3k }:
> +{ lib, buildPythonPackage, fetchFromGitHub, zope_interface, isPy3k }:
>  
>  buildPythonPackage rec {
>    pname = "python-application";
> -  version = "2.7.0";
> +  version = "2.8.0";

This is used by exactly 1 other package in all of NixPkgs, and that package actually asserts that we need  2.8.0:
https://github.com/AGProjects/python-otr/blob/master/setup.py#L22
