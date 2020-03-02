From: "LBensman" <LBensman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Referencing anything in `pkgs.pkgsMusl` causes hours-long build.
Date: Mon, 02 Mar 2020 22:35:06 +0000
Message-ID: <81137.c593659072@nixpkgs.nixlore.dev>
In-Reply-To: <81137@nixpkgs.nixlore.dev>
References: <81137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81137#issuecomment-593659072
X-GitHub-Login: LBensman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthewbauer, Ah, if I understand correctly what you're saying, it would get pre-built if it were a cross-compilation definition (run in one architecture and target a different one for output), but b/c its same architecture, it's not part of that cross-trunk job?

Yes, I think just building `pkgsMusl.stdenv` should get most of those long-compiling dependent derivations taken care of where one could just build their final target(s) directly.

The only other thing I'd suggest including with `pkgsMusl.stdenv` is `pkgsMusl.llvmPackages_latest` to include not just gcc-based toolchain, but clang/llvm toolchain as well so that environment is ready for both (as many use clang for C/C++ compilation).  But if clang/llvm is too much, then at least `pkgsMusl.stdenv` would already go a long way in making that whole section useful!!!
