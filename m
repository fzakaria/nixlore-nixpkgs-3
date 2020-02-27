From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.digital-ocean: 1.13.2 -> 1.15.0
Date: Thu, 27 Feb 2020 23:43:02 +0000
Message-ID: <81217.rc385434125@nixpkgs.nixlore.dev>
In-Reply-To: <81217.patch.8653b7ab87e2@nixpkgs.nixlore.dev>
References: <81217@nixpkgs.nixlore.dev> <81217.patch.8653b7ab87e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81217#discussion_r385434125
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

for expressions in `python-modules`, please import the packages individually
```suggestion
, jsonpickle
, requests
, pytest
, responses
```
