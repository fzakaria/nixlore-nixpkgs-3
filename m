From: "costrouc" <costrouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.jupyter-repo2docker: init at 0.6.0
Date: Tue, 18 Sep 2018 17:46:57 +0000
Message-ID: <46671.rc218530301@nixpkgs.nixlore.dev>
In-Reply-To: <46671.rc218510217@nixpkgs.nixlore.dev>
References: <46671@nixpkgs.nixlore.dev> <46671.rc218510217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46671#discussion_r218530301
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jupyter-repo2docker/default.nix b/pkgs/development/python-modules/jupyter-repo2docker/default.nix
> @@ -0,0 +1,38 @@
> +{ stdenv
> +, buildPythonPackage
> +, fetchPypi
> +, pkgs

So the reason that I did this is that the package is `pkgs.docker` that is a name collision with `pkgs.pythonPackages.docker`. Perfect time to ask how should this be handled? Is renaming the correct approach and what is the tradition?

```
  jupyter-repo2docker = callPackage ../development/python-modules/jupyter-repo2docker {
    docker = pkgs.docker;
    python-docker = docker;
  };
```
