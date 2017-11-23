From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jupyterhub - the sequel
Date: Thu, 23 Nov 2017 08:08:53 +0000
Message-ID: <31950.rc152737883@nixpkgs.nixlore.dev>
In-Reply-To: <31950.rc152715732@nixpkgs.nixlore.dev>
References: <31950@nixpkgs.nixlore.dev> <31950.rc152715732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31950#discussion_r152737883
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -10042,6 +10048,8 @@ in {
>  
>    jupyter_core = callPackage ../development/python-modules/jupyter_core { };
>  
> +  jupyterhub = callPackage ../development/python-modules/jupyterhub { };

Yes and no, its a bit tricky. The jupyterhub and the notebook are applications, and could/should be outside of `python-packages.nix`, but notebook needs a kernel and that one needs to be inside `python-packages.nix`. Doing it that way requires a bit more setup to get e.g. a Python 3 kernel with a Python 2 notebook, so this is a more pragmatic solution. In the long-term I think we should go in that direction, providing a function that allows you to add kernels to your notebook.
