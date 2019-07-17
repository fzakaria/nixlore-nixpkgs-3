From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Fix 8 python packages in python-unstable
Date: Wed, 17 Jul 2019 01:31:56 +0000
Message-ID: <64952.rc304187952@nixpkgs.nixlore.dev>
In-Reply-To: <64952.patch.1659822cd415@nixpkgs.nixlore.dev>
References: <64952@nixpkgs.nixlore.dev> <64952.patch.1659822cd415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64952#discussion_r304187952
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-mock/default.nix b/pkgs/development/python-modules/pytest-mock/default.nix
> @@ -10,10 +17,19 @@ buildPythonPackage rec {
>    };
>  
>    propagatedBuildInputs = lib.optional (!isPy3k) mock;
> -  nativeBuildInputs = [ setuptools_scm pytest ];
> +
> +  buildInputs = [
> +   setuptools_scm

This is not native?
