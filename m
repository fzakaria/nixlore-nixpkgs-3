From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.asana: fix build
Date: Mon, 12 Mar 2018 19:37:51 +0000
Message-ID: <36773.rc173921982@nixpkgs.nixlore.dev>
In-Reply-To: <36773.patch.17e1795db014@nixpkgs.nixlore.dev>
References: <36773@nixpkgs.nixlore.dev> <36773.patch.17e1795db014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36773#discussion_r173921982
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/asana/default.nix b/pkgs/development/python-modules/asana/default.nix
> @@ -1,24 +1,20 @@
> [...]
> +{ lib, buildPythonPackage, pytest, requests, requests_oauthlib, six
> +, fetchFromGitHub, responses, stdenv
>  }:
>  
>  buildPythonPackage rec {
>    pname = "asana";
> -  version = "0.7.0";
> +  version = "v0.7.0";

In nixpkgs the version part of name should start with a digit.
