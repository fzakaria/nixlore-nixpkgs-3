From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wasilibc: 20190413 -> 20190712
Date: Wed, 17 Jul 2019 15:44:33 +0000
Message-ID: <64988.c512337563@nixpkgs.nixlore.dev>
In-Reply-To: <64988@nixpkgs.nixlore.dev>
References: <64988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64988#issuecomment-512337563
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks okay! Can you verify that a C program built, runs on wasmtime? I need to add an official test, but you can do something like this:
```shell
$ > test.c <<EOF
#include <stdio.h>
int main() {
  printf("Fibonacci\n");
  unsigned long a, b = 1;
  for (int i = 1; i < 50; i++) {
    unsigned long c = a + b;
    printf("%i: %lu\n", i, c);
    a = b; b = c;
  }
  return 0;
}
EOF
$ nix-shell -I nixpkgs=./. -p pkgsCross.wasi32.stdenv.cc wasmtime --run "wasm32-unknown-wasi-cc test.c && wasmtime a.out"
```
Mostly want to make sure we don't need to update wasmtime as well.
