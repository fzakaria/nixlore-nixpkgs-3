From: "nalbyuites" <nalbyuites@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pgsanity: init at 0.2.9
Date: Thu, 10 Jan 2019 09:15:07 +0000
Message-ID: <53733.rc246682570@nixpkgs.nixlore.dev>
In-Reply-To: <53733.rc246674394@nixpkgs.nixlore.dev>
References: <53733@nixpkgs.nixlore.dev> <53733.rc246674394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53733#discussion_r246682570
X-GitHub-Login: nalbyuites
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pgsanity/default.nix b/pkgs/development/python-modules/pgsanity/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +, postgresql }:
> +
> +buildPythonPackage rec {
> +  pname = "pgsanity";
> +  version = "0.2.9";
> +  rev = "3bd391be1c5f0e2ce041652bdaf1d6b54424c6d8";
> +
> +  src = fetchFromGitHub {

@Ma27 I did want to use `fetchPypi` at first, but saw that the [last release date](https://pypi.org/project/pgsanity/#history) there was Apr 24 2017 and there had been [several minor commits](https://github.com/markdrago/pgsanity/commits/master) since then on `GitHub`.

However, these commits are mostly documentation and don't seem to affect any core functionality. If it is more appropriate, please let me know and I can quickly make the change to `fetchPypi`.
