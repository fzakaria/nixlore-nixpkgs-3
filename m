From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ledger-autosync: init at 1.0.0
Date: Sat, 05 Jan 2019 21:10:19 +0000
Message-ID: <53261.rc245488756@nixpkgs.nixlore.dev>
In-Reply-To: <53261@nixpkgs.nixlore.dev>
References: <53261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53261#discussion_r245488756
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fuzzywuzzy/default.nix b/pkgs/development/python-modules/fuzzywuzzy/default.nix
> @@ -0,0 +1,23 @@
> +{ stdenv, buildPythonPackage, python, fetchFromGitHub, python-Levenshtein, pycodestyle, hypothesis, pytest }:
> +
> +buildPythonPackage rec {
> +  pname = "fuzzywuzzy";
> +  version = "0.16.0";
> +
> +  src = fetchFromGitHub {

Looked at https://pypi.org/project/fuzzywuzzy/0.17.0/ and I've found the test in the tarball :smile: 
So please use `fetchPypi`.
