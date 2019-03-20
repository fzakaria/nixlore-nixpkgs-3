From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] llvmPackages_8: rc5 -> 8.0.0 release!
Date: Wed, 20 Mar 2019 19:43:56 +0000
Message-ID: <57970.rc267515255@nixpkgs.nixlore.dev>
In-Reply-To: <57970.patch.0a97ce5f56f4@nixpkgs.nixlore.dev>
References: <57970@nixpkgs.nixlore.dev> <57970.patch.0a97ce5f56f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57970#discussion_r267515255
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -6899,7 +6900,7 @@ in
>  
>    crossLibcStdenv = overrideCC stdenv
>      (if stdenv.targetPlatform.useLLVM or false
> -     then buildPackages.llvmPackages_7.lldClangNoLibc
> +     then buildPackages.llvmPackages_8.lldClangNoLibc

Do you think a version makes sense here? Not sure how to handle it, but I would prefer if just used the "stable" llvmPackages. I guess we can do that later once everything is on llvm 8.
