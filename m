From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Jupyterlab 0.31.12
Date: Sat, 07 Apr 2018 19:04:18 +0000
Message-ID: <38566.rc179925244@nixpkgs.nixlore.dev>
In-Reply-To: <38566.patch.48bc430dea3a@nixpkgs.nixlore.dev>
References: <38566@nixpkgs.nixlore.dev> <38566.patch.48bc430dea3a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38566#discussion_r179925244
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jupyterlab/default.nix b/pkgs/development/python-modules/jupyterlab/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  propagatedBuildInputs = [
> +    ipython_genutils
> +    jupyterlab_launcher
> +    notebook
> +  ];
> +
> +  # No tests in archive
> +  doCheck = false;

Seems like there are tests in `jupyterlab/tests`. However, it seems like node is required:

> Please install nodejs 5+ and npm before continuing.
