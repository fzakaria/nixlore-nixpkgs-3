From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vdirsyncer: 0.17.0a3 -> 2018-08-05
Date: Sun, 30 Dec 2018 04:07:59 +0000
Message-ID: <53040.rc244523723@nixpkgs.nixlore.dev>
In-Reply-To: <53040.patch.36b6c2170bcd@nixpkgs.nixlore.dev>
References: <53040@nixpkgs.nixlore.dev> <53040.patch.36b6c2170bcd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53040#discussion_r244523723
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/vdirsyncer/default.nix b/pkgs/tools/misc/vdirsyncer/default.nix
> @@ -1,27 +1,28 @@
> [...]
>  
>  # Packaging documentation at:
>  # https://github.com/untitaker/vdirsyncer/blob/master/docs/packaging.rst
> -let
> -  pythonPackages = python3Packages;
> -  version = "0.17.0a3";
> +python3Packages.buildPythonApplication rec {
> +  version = "2018-08-05";

```suggestion
  version = "unstable-2018-08-05";
```

When version is not a release but a commit from a repository we use this format.
