From: "leenaars" <leenaars@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pythonPackages update: asn1ate and asn2quickder
Date: Tue, 23 Jan 2018 07:41:37 +0000
Message-ID: <34161.rc163163207@nixpkgs.nixlore.dev>
In-Reply-To: <34161.rc163092322@nixpkgs.nixlore.dev>
References: <34161@nixpkgs.nixlore.dev> <34161.rc163092322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34161#discussion_r163163207
X-GitHub-Login: leenaars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/asn2quickder/default.nix b/pkgs/development/tools/asn2quickder/default.nix
> @@ -1,30 +1,22 @@
> -{ stdenv, fetchFromGitHub, python2Packages, makeWrapper }:
> +{ stdenv, fetchFromGitHub, python2Packages, makeWrapper, cmake }:
>  
> -stdenv.mkDerivation rec {
> +python2Packages.buildPythonPackage rec {

@dotlambda: When I do that, for some reason it tries to create a wheel and cannot find six. So it doesn't build anymore.

It builds perfectly fine as is. Would it not be okay to leave it as is? I only did a version bump...
