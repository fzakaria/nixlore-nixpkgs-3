From: "eamsden" <eamsden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_6.compiler-rt: Backport cross-compilation fixes...
Date: Tue, 14 May 2019 16:51:54 +0000
Message-ID: <61500.rc283900084@nixpkgs.nixlore.dev>
In-Reply-To: <61500.rc283880884@nixpkgs.nixlore.dev>
References: <61500@nixpkgs.nixlore.dev> <61500.rc283880884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61500#discussion_r283900084
X-GitHub-Login: eamsden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/6/crtbegin-and-end.patch b/pkgs/development/compilers/llvm/6/crtbegin-and-end.patch
> @@ -0,0 +1,595 @@
> +Get crtbegin and crtend without compiler GCC! PR is at https://reviews.llvm.org/D28791

The patch in question is already being applied to LLVM 7 to make cross-compilation work, I merely backported it to 6 (I'm doing Haskell cross-compilation and GHC 8.6.4 needs LLVM 6.) Perhaps since this is already in place for LLVM 7 it could just be merged for LLVM 6 and then all the LLVMs could be updated with the resolution to the above thread?

Also, I'm cross-compiling to ARM and have not encountered the mentioned issue with the patched LLVM v6 in this PR.
