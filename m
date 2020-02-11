From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How should we build packages with clang and OpenMP?
Date: Tue, 11 Feb 2020 11:14:51 +0000
Message-ID: <79818.c584586622@nixpkgs.nixlore.dev>
In-Reply-To: <79818@nixpkgs.nixlore.dev>
References: <79818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79818#issuecomment-584586622
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some packages just use `lib.optional stdenv.cc.isClang llvmPackages.openmp`, ignoring the the fact that the `openmp` version is tied to a specific LLVM release.

This might result in the package being built with e.g. `llvmPackages_9` but using `llvmPackages_7.openmp`; I suspect that's wrong and might be buggy.

Examples:

* `darktable`: https://github.com/NixOS/nixpkgs/blob/6a9ba2f5f483028f5a111862765b8bb9b8a2ed00/pkgs/applications/graphics/darktable/default.nix#L28 (https://github.com/NixOS/nixpkgs/commit/db60032141518698f653f3057e2b8247dce97551) -- CC @hamishmack 
* `bayescan`: https://github.com/NixOS/nixpkgs/blob/6a9ba2f5f483028f5a111862765b8bb9b8a2ed00/pkgs/applications/science/biology/bayescan/default.nix#L13 -- CC @bzizou 
* `nextpnr`: https://github.com/NixOS/nixpkgs/blob/6a9ba2f5f483028f5a111862765b8bb9b8a2ed00/pkgs/development/compilers/nextpnr/default.nix#L44 (https://github.com/NixOS/nixpkgs/commit/cd4cba3e88c7d04f8d88232c35c48575664bc679) -- CC @emilazy @thoughtpolice
