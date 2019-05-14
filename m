From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_6.compiler-rt: Backport cross-compilation fixes...
Date: Tue, 14 May 2019 17:57:18 +0000
Message-ID: <61500.rc283926766@nixpkgs.nixlore.dev>
In-Reply-To: <61500.rc283880884@nixpkgs.nixlore.dev>
References: <61500@nixpkgs.nixlore.dev> <61500.rc283880884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61500#discussion_r283926766
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/6/crtbegin-and-end.patch b/pkgs/development/compilers/llvm/6/crtbegin-and-end.patch
> @@ -0,0 +1,595 @@
> +Get crtbegin and crtend without compiler GCC! PR is at https://reviews.llvm.org/D28791

You shouldn't need clang for GHC cross compilation. LLVM should just work on its own. Are you on nixpkgs-unstable or 19.03?
