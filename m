From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Hangups at 0.4.4
Date: Fri, 02 Mar 2018 00:46:19 +0000
Message-ID: <36189.rc171739027@nixpkgs.nixlore.dev>
In-Reply-To: <36189.patch.726dda6065e2@nixpkgs.nixlore.dev>
References: <36189@nixpkgs.nixlore.dev> <36189.patch.726dda6065e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36189#discussion_r171739027
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/hangups/default.nix b/pkgs/applications/networking/instant-messengers/hangups/default.nix
> @@ -0,0 +1,88 @@
> +{ pkgs, stdenv, python3 }:
> +let 
> +  packageOverrides = self: super:{
> +    ConfigArgParse = python3.pkgs.buildPythonPackage rec {
> +      src = python3.pkgs.fetchPypi {
> +        pname = "ConfigArgParse";
> +        version = "0.11.0";

`version` has to be specified inside `super.ConfigArgParse.override` instead of inside the `src`. You can use `inherit version` here.
