From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Python: indicate whether a derivation provides a Python module
Date: Fri, 20 Oct 2017 16:19:14 +0000
Message-ID: <30606.rc146007100@nixpkgs.nixlore.dev>
In-Reply-To: <30606.patch.985f0ce15dc1@nixpkgs.nixlore.dev>
References: <30606@nixpkgs.nixlore.dev> <30606.patch.985f0ce15dc1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30606#discussion_r146007100
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -80,10 +84,21 @@ let
>          else throw "Unsupported kind ${kind}");
>      in fetcher (builtins.removeAttrs attrs ["format"]) );
>  
> +  # Check whether a derivation provides a Python module.
> +  hasPythonModule = drv: (hasAttr "pythonModule" drv) && ( (getAttr "pythonModule" drv) == python);
> +
> +  # Recurse into a list of Python modules, returning all Python modules that are required.
> +  requiredModules = drvs: filter hasPythonModule (closePropagation drvs);

Maybe name it ```requiredPythonModules``` or even ```recursiveFilterPythonModules```. The meaning of ```requiredModules``` is hard to understand if you don't think in the context of Python modules.
