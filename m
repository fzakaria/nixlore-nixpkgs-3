From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pgsanity: init at 0.2.9
Date: Thu, 10 Jan 2019 10:09:11 +0000
Message-ID: <53733.rc246700492@nixpkgs.nixlore.dev>
In-Reply-To: <53733.rc246674394@nixpkgs.nixlore.dev>
References: <53733@nixpkgs.nixlore.dev> <53733.rc246674394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53733#discussion_r246700492
X-GitHub-Login: Ma27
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

The unreleased commits were mainly focused on getting a Docker setup working right (and one commit about FreeBSD in the README)? Correct me if I'm wrong, but I don't think that it's worth using the GitHub tarball rather than the PyPI tarball because of those commits.

(A valid reason would be missing tests in the PyPI tarball for instance)
