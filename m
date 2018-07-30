From: "borisbabic" <borisbabic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gitAndTools.pre-commit: init at 1.10.4
Date: Mon, 30 Jul 2018 22:58:51 +0000
Message-ID: <44239.rc206348745@nixpkgs.nixlore.dev>
In-Reply-To: <44239.rc206332095@nixpkgs.nixlore.dev>
References: <44239@nixpkgs.nixlore.dev> <44239.rc206332095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44239#discussion_r206348745
X-GitHub-Login: borisbabic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -8420,6 +8420,8 @@ with pkgs;
>  
>    pyprof2calltree = pythonPackages.callPackage ../development/tools/profiling/pyprof2calltree { };
>  
> +  pre-commit = pythonPackages.callPackage ../development/tools/pre-commit { };

So I don't have to list individual requirements for pre-commit, just for the modules? Or am I misunderstanding something.

I'll use python3. Is the preferred method to do the following here:

```nix
  pre-commit = callPackage ../development/tools/pre-commit {
    pythonPackages = python3Packages;
  };
```
