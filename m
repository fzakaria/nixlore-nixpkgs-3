From: "tbenst" <tbenst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [Do Not Merge [yet]] Update jupyterlab
Date: Mon, 04 Nov 2019 02:22:32 +0000
Message-ID: <67423.rc341890383@nixpkgs.nixlore.dev>
In-Reply-To: <67423.patch.8b0d8d650ff1@nixpkgs.nixlore.dev>
References: <67423@nixpkgs.nixlore.dev> <67423.patch.8b0d8d650ff1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67423#discussion_r341890383
X-GitHub-Login: tbenst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -2495,9 +2496,9 @@ in {
>  
>    jupyterlab_launcher = callPackage ../development/python-modules/jupyterlab_launcher { };
>  
> -  jupyterlab_server = callPackage ../development/python-modules/jupyterlab_server { };
> +  jupyterlab_server = throw "pkgs.python3.pkgs.jupyterlab_server has moved to pkgs.jupyterlab_server";

I think we want to keep as a python module for reasons explained in https://github.com/NixOS/nixpkgs/pull/67423#issuecomment-538420909
