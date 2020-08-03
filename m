From: "stephane-rolland" <stephane-rolland@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging up CLING (or dealing with multiple external sources in a single package)
Date: Mon, 03 Aug 2020 08:51:09 +0000
Message-ID: <29661.c667896861@nixpkgs.nixlore.dev>
In-Reply-To: <29661@nixpkgs.nixlore.dev>
References: <29661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29661#issuecomment-667896861
X-GitHub-Login: stephane-rolland
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have updated @thomasjm nix file with the latest head revision & sha256 for cling, cland, and llvm. 
The compilation of LLVM *still* seems to have an issue.

I have tried with different revisions of LLVM, (with one month of commit history less each time), and they all break.

EDIT: this paragraph below is a totally wrong track, I had not seen the error in the build log which appears long before the build breaks.

I have found an extremely similar issue (not related to nixos) from March 2017, with the build of LLVM but for MacOS. [In that thread](https://github.com/llvm-hs/homebrew-llvm/issues/3),  they say thing should go smooth if disabling `compiler-rt`. They were suggesting an issue with the build system of the person who opened the ticket.

According to this thread, it should be possible to circumvent the error by removing the compilation flag -DLLVM_ENABLE_ASSERTIONS=ON  from the build of LLVM.

For the moment I don't know how to make nix-build+CMake much more verbose, as the real error is almost NOT displayed at all. 
It only outputs: `make: *** [Makefile:152: all] Error 2` . => I'd like to check if the error is indeed the same as (https://github.com/llvm-hs/homebrew-llvm/issues/3), i.e. https://gist.github.com/zmactep/6376b7d025eacc1d8c33c6283bbb30d5#file-gistfile1-txt-L938.
