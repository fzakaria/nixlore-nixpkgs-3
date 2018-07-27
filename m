From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] llvm-packages: fix manpages on darwin
Date: Fri, 27 Jul 2018 22:03:16 +0000
Message-ID: <44164.rc205910242@nixpkgs.nixlore.dev>
In-Reply-To: <44164.rc205902918@nixpkgs.nixlore.dev>
References: <44164@nixpkgs.nixlore.dev> <44164.rc205902918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44164#discussion_r205910242
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -6213,6 +6213,7 @@ with pkgs;
>    };
>  
>    clang = llvmPackages.clang;
> +  clang-manpages = llvmPackages.clang-manpages;

Also nix-env -i clang is bad practice and doesn't even work properly. Given https://github.com/NixOS/nixpkgs/issues/24717 I actually consider this to be an advantage.
