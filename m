From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Math classes 1.0.7
Date: Tue, 31 Oct 2017 22:19:50 +0000
Message-ID: <30934.rc148142849@nixpkgs.nixlore.dev>
In-Reply-To: <30934.patch.49c5a75cfbd8@nixpkgs.nixlore.dev>
References: <30934@nixpkgs.nixlore.dev> <30934.patch.49c5a75cfbd8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30934#discussion_r148142849
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/coq-modules/math-classes/default.nix b/pkgs/development/coq-modules/math-classes/default.nix
> @@ -1,21 +1,22 @@
> -{ stdenv, fetchurl, coq }:
> +{ stdenv, fetchFromGitHub, coq, coqPackages }:
>  
> -stdenv.mkDerivation {
> -  name = "coq${coq.coq-version}-math-classes-1.0.6";
> +if ! stdenv.lib.versionAtLeast coq.coq-version "8.6" then
> +  throw "Math-Classes requires Coq 8.6 or later."

Is this true? How difficult is it to keep the old package for 8.5 alive?
