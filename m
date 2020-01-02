From: "aherrmann" <aherrmann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Listing clang before or after clang-tools in buildInputs results in a different clangd version.
Date: Thu, 02 Jan 2020 09:55:44 +0000
Message-ID: <76486.c570161254@nixpkgs.nixlore.dev>
In-Reply-To: <76486@nixpkgs.nixlore.dev>
References: <76486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76486#issuecomment-570161254
X-GitHub-Login: aherrmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NilsIrl `clang-tools` creates a wrapper for `clangd` that defines the environment variables `CPATH` and `CPLUS_INCLUDE_PATH`. So, both `clang` and `clang-tools` provide different `clangd`. It seems that `clangd` in LSP is only able to find `stdio.h` with the `clang-tools` version of `clangd`. That's why the order matters. 

Looking at the definitions of `clang` and `clang-tools` in `pkgs/top-level/all-packages.nix` I also noticed that they are using different LLVM versions by default. `clang` is defined using `llvmPackages` and `clang-tools` using `llvmPackages_latest`. See https://github.com/NixOS/nixpkgs/commit/8dddd6d4a1a276e00501595f19d6eaaede41c1b1 (couldn't find a related PR). I'm not sure if that could cause further problems. CC @orivej who authored that commit.
