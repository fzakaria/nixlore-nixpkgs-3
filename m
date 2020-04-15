From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linode-cli: remove deprecated perl version, init python version at 2.14.1
Date: Wed, 15 Apr 2020 05:32:38 +0000
Message-ID: <85238.rc408590280@nixpkgs.nixlore.dev>
In-Reply-To: <85238.patch.ccd6892678b5@nixpkgs.nixlore.dev>
References: <85238@nixpkgs.nixlore.dev> <85238.patch.ccd6892678b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85238#discussion_r408590280
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -26295,7 +26295,9 @@ in
>  
>    xib2nib = callPackage ../development/tools/xib2nib {};
>  
> -  linode-cli = callPackage ../tools/virtualization/linode-cli { };
> +  linode-cli = callPackage ../tools/virtualization/linode-cli {
> +    inherit (python3Packages) buildPythonApplication terminaltables colorclass requests pyyaml setuptools;
> +  };

python3Packages is it's own packages set
```suggestion
  linode-cli = python3Packages.callPackage ../tools/virtualization/linode-cli {  };
```
