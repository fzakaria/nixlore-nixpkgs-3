From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] LLVM, clang, and lldb 3.6
Date: Thu, 05 Mar 2015 14:50:34 +0000
Message-ID: <6668.c77376403@nixpkgs.nixlore.dev>
In-Reply-To: <6668@nixpkgs.nixlore.dev>
References: <6668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6668#issuecomment-77376403
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libc++{,-abi} fail because clang is unable to build anything. Building `int main () { return 0; }` fails to link with:

> "/nix/store/3yw32gs5mwp2nlarqnqrnjrhpkm5a4qp-clang-wrapper-3.6.0/bin/ld" --eh-frame-hdr -m elf_x86_64 -o tst /nix/store/93zfs0zzndi7pkjkjxawlafdj8m90kg5-glibc-2.20/lib/crt1.o /nix/store/93zfs0zzndi7pkjkjxawlafdj8m90kg5-glibc-2.20/lib/crti.o crtbegin.o -L/nix/store/93zfs0zzndi7pkjkjxawlafdj8m90kg5-glibc-2.20/lib -L/nix/store/qbsyxraq0gixjj6k5cacn7n0m0ylynr8-clang-3.6.0/bin/../lib -dynamic-linker /nix/store/93zfs0zzndi7pkjkjxawlafdj8m90kg5-glibc-2.20/lib/ld-linux-x86-64.so.2 /tmp/test-850583.o -lgcc --as-needed -lgcc_s --no-as-needed -lc -lgcc --as-needed -lgcc_s --no-as-needed crtend.o /nix/store/93zfs0zzndi7pkjkjxawlafdj8m90kg5-glibc-2.20/lib/crtn.o
> /nix/store/lcv1lkgmxdhpiw7b9k25xr9yfpxpilzc-binutils-2.23.1/bin/ld: cannot find crtbegin.o: No such file or directory
> /nix/store/lcv1lkgmxdhpiw7b9k25xr9yfpxpilzc-binutils-2.23.1/bin/ld: cannot find -lgcc
> /nix/store/lcv1lkgmxdhpiw7b9k25xr9yfpxpilzc-binutils-2.23.1/bin/ld: cannot find -lgcc_s

It's unclear whether this is an error of not providing the right linker search paths or clang passing unnecessary `-l` flags.
