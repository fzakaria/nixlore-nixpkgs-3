From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libc++3.7: fix to use with clang 3.9
Date: Sat, 31 Dec 2016 16:37:15 +0000
Message-ID: <21541.c269872502@nixpkgs.nixlore.dev>
In-Reply-To: <21541@nixpkgs.nixlore.dev>
References: <21541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21541#issuecomment-269872502
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nix builds compilers that don't remember about their "native" standard libraries. The path to the library is set by cc-wrapper instead. So putting llvm/clang 3.9 into ```buildInputs``` seems to be not enough to enable libc++3.9. And then there is a question whether we want to use libc++ 3.9 because YCM in principle depends on boost, which on nix darwin stdenv is built against libc++ 3.7, so there could be C++ ABI incompatibilities. Other significant dependency is libclang from clang 3.9, which seem to have only C ABI, so that is safe.
