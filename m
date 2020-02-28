From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.digital-ocean: 1.13.2 -> 1.15.0
Date: Fri, 28 Feb 2020 00:54:42 +0000
Message-ID: <81217.rc385455034@nixpkgs.nixlore.dev>
In-Reply-To: <81217.rc385434125@nixpkgs.nixlore.dev>
References: <81217@nixpkgs.nixlore.dev> <81217.rc385434125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81217#discussion_r385455034
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/digitalocean/default.nix b/pkgs/development/python-modules/digitalocean/default.nix
> @@ -1,23 +1,44 @@
> -{ stdenv, buildPythonPackage, fetchPypi, requests, jsonpickle }:
> +{ buildPythonPackage
> +, fetchFromGitHub
> +, pythonPackages

There's a lot of cases in applications where you want to change the version of a single package. Essentially, makes it easier to override individual dependencies.
