From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jupyterlab: Fix build
Date: Wed, 24 Apr 2019 15:29:36 +0000
Message-ID: <60159.rc278185832@nixpkgs.nixlore.dev>
In-Reply-To: <60159.patch.ef798d1ad689@nixpkgs.nixlore.dev>
References: <60159@nixpkgs.nixlore.dev> <60159.patch.ef798d1ad689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60159#discussion_r278185832
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jupyterlab/default.nix b/pkgs/development/python-modules/jupyterlab/default.nix
> @@ -22,6 +23,14 @@ buildPythonPackage rec {
>      "--set" "JUPYTERLAB_DIR" "$out/share/jupyter/lab"
>    ];
>  
> +  patches = [
> +    (fetchpatch {
> +      name = "Bump-jupyterlab_server-version";
> +      url = "https://github.com/jupyterlab/jupyterlab/commit/3b8d451e6f9a4c609e60cde5fbb3cc84aae79951.patch";

```suggestion
      url = https://github.com/jupyterlab/jupyterlab/commit/3b8d451e6f9a4c609e60cde5fbb3cc84aae79951.patch;
```
