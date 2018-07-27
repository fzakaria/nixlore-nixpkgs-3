From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] llvm-packages: fix manpages on darwin
Date: Fri, 27 Jul 2018 21:22:27 +0000
Message-ID: <44164.rc205902918@nixpkgs.nixlore.dev>
In-Reply-To: <44164.patch.2100f462a5f5@nixpkgs.nixlore.dev>
References: <44164@nixpkgs.nixlore.dev> <44164.patch.2100f462a5f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44164#discussion_r205902918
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

I definitely dislike this because with basically every other package you can just do ```${lib.getOutput "man" pkg}/share/man``` to get the manpages. I guess it's okay as a short term fix but it just seems like something to be avoided. What if we just made this ```clang = llvmPackages.clang-manpages```? I think most users want clang with manpages & this will only be used when people are doing ```nix-env -iA nixpkgs.clang``` (stdenv uses llvmPackages directly IIRC).
