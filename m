From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add optional manylinux1 (PEP 513) support for Python
Date: Fri, 15 Feb 2019 09:43:14 +0000
Message-ID: <55812.rc257164730@nixpkgs.nixlore.dev>
In-Reply-To: <55812.patch.12154b1788a4@nixpkgs.nixlore.dev>
References: <55812@nixpkgs.nixlore.dev> <55812.patch.12154b1788a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55812#discussion_r257164730
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/manylinux1.nix b/pkgs/development/interpreters/python/manylinux1.nix
> @@ -0,0 +1,73 @@
> [...]
> +
> +with stdenv.lib;
> +with pkgs;
> +
> +rec {
> +  # To be manylinux1 compatible, we have to be able to link against any of the libraries below (PEP 513)
> +  # https://www.python.org/dev/peps/pep-0513
> +  desiredLibraries = [

suggest creating an attribute set, with the libraries as keys and lists of packages as values.
