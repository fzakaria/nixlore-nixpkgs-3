From: "DieGoldeneEnte" <DieGoldeneEnte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages_latest: llvm9->llvm10
Date: Mon, 06 Apr 2020 06:32:30 +0000
Message-ID: <84096.rc403856608@nixpkgs.nixlore.dev>
In-Reply-To: <84096.rc403762700@nixpkgs.nixlore.dev>
References: <84096@nixpkgs.nixlore.dev> <84096.rc403762700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84096#discussion_r403856608
X-GitHub-Login: DieGoldeneEnte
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

After looking how this is usually done, I changed the lines to use throw. This prevents `llvm-polly`/`clang-polly`, but also provides an error message to the user. I think this is the best solution.

Thanks for finding the typo :)
