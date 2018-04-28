From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] pythonPackages.pymc3 init at 3.2
Date: Sat, 28 Apr 2018 20:21:45 +0000
Message-ID: <39660.rc184864131@nixpkgs.nixlore.dev>
In-Reply-To: <39660.patch.7ca9811369d3@nixpkgs.nixlore.dev>
References: <39660@nixpkgs.nixlore.dev> <39660.patch.7ca9811369d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39660#discussion_r184864131
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -10135,7 +10135,9 @@ in {
>  
>    pygraphviz = callPackage ../development/python-modules/pygraphviz { };
>  
> -  pymc3 = callPackage ../development/python-modules/pymc3 { };
> +  pymc3 = if pythonAtLeast "3.5"

Please use `disabled = pythonOlder "3.5"` instead.
