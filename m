From: "linquize" <linquize@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clang 3.5 linker failed
Date: Sat, 21 Feb 2015 16:30:29 +0000
Message-ID: <6449.c75379224@nixpkgs.nixlore.dev>
In-Reply-To: <6449@nixpkgs.nixlore.dev>
References: <6449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6449#issuecomment-75379224
X-GitHub-Login: linquize
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is sample command line that works.

```
export COMPILER_ROOT=/nix/store/k0vqprjmxybr7clvfljk13zsdjwklcch-bootstrap-tools/lib
# COMPILER_PATH is a special variable in clang
export COMPILER_PATH=$COMPILER_ROOT/gcc/x86_64-unknown-linux-gnu/4.8.3

/nix/store/4w22i8zvvws0qxp5w4jhbk8b1bj8i0y9-clang-wrapper-3.5.0/bin/clang -v hello.c -L$COMPILER_ROOT -L$COMPILER_PATH
```
