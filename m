From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] colmap: init at 3.5
Date: Fri, 30 Aug 2019 12:22:43 +0000
Message-ID: <67759.rc319487145@nixpkgs.nixlore.dev>
In-Reply-To: <67759.patch.a911e0eba652@nixpkgs.nixlore.dev>
References: <67759@nixpkgs.nixlore.dev> <67759.patch.a911e0eba652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67759#discussion_r319487145
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -7371,6 +7371,9 @@ in
>  
>    colm = callPackage ../development/compilers/colm { };
>  
> +  colmap = callPackage ../applications/science/misc/colmap { };
> +  colmapWithCuda = colmap.override { cudaSupport = true; };

```suggestion
  colmapWithCuda = callPackage ../application/science/misc/colmap { cudaSupport = true; };
```
I'm not actually sure which is preferred so let someone else comment before changing this
