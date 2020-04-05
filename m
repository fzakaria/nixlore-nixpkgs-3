From: "ggreif" <ggreif@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages_latest: llvm9->llvm10
Date: Sun, 05 Apr 2020 22:00:48 +0000
Message-ID: <84096.rc403762700@nixpkgs.nixlore.dev>
In-Reply-To: <84096.patch.671733227c51@nixpkgs.nixlore.dev>
References: <84096@nixpkgs.nixlore.dev> <84096.patch.671733227c51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84096#discussion_r403762700
X-GitHub-Login: ggreif
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -7994,8 +7994,10 @@ in
>        useMacosReexportHack = true;
>      };
>    };
> -  llvm-polly = llvmPackages_latest.llvm-polly;
> -  clang-polly = llvmPackages_latest.clang.override { cc = llvmPackages_latest.clang-polly-unwrapped; };
> +
> +  # llvm and clang are build with polly by default

```suggestion
  # llvm and clang are built with polly by default
```
