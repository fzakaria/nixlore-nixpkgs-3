From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] llvm-packages: fix manpages on darwin
Date: Fri, 27 Jul 2018 23:14:49 +0000
Message-ID: <44164.rc205919591@nixpkgs.nixlore.dev>
In-Reply-To: <44164.rc205902918@nixpkgs.nixlore.dev>
References: <44164@nixpkgs.nixlore.dev> <44164.rc205902918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44164#discussion_r205919591
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -6213,6 +6213,7 @@ with pkgs;
>    };
>  
>    clang = llvmPackages.clang;
> +  clang-manpages = llvmPackages.clang-manpages;

FWIW If we bind `clang-manpages` and `clang-nomanpages`, we can in a "late bind" fashion do the man output trick so that the bootstrap-persisted clang and fresh manpages are combined together
