From: "disassembler" <disassembler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] colmap: init at 3.5
Date: Sat, 31 Aug 2019 04:54:05 +0000
Message-ID: <67759.rc319711523@nixpkgs.nixlore.dev>
In-Reply-To: <67759.rc319487145@nixpkgs.nixlore.dev>
References: <67759@nixpkgs.nixlore.dev> <67759.rc319487145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67759#discussion_r319711523
X-GitHub-Login: disassembler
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

if it's short, putting it on a single line is fine. if it's longer typically use:
```
pkgs.callPackages ../path/to {
  foo = true;
  bar = false;
};
