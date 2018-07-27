From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] llvm-packages: fix manpages on darwin
Date: Fri, 27 Jul 2018 23:31:08 +0000
Message-ID: <44164.rc205921241@nixpkgs.nixlore.dev>
In-Reply-To: <44164.rc205902918@nixpkgs.nixlore.dev>
References: <44164@nixpkgs.nixlore.dev> <44164.rc205902918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44164#discussion_r205921241
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -6213,6 +6213,7 @@ with pkgs;
>    };
>  
>    clang = llvmPackages.clang;
> +  clang-manpages = llvmPackages.clang-manpages;

Ok I guess it is okay in this instance just because of the complications of bootstrapping/stdenv. But in general asking people to remember things like ```x-manpages``` seems like a bad idea. #24717 is definitely a bug that affects this but we shouldn't let it dictate how these things work.
