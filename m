From: "cyounkins" <cyounkins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mprime build failure on macos 10.14.1
Date: Sun, 14 Mar 2021 06:47:33 +0000
Message-ID: <52933.c798845143@nixpkgs.nixlore.dev>
In-Reply-To: <52933@nixpkgs.nixlore.dev>
References: <52933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52933#issuecomment-798845143
X-GitHub-Login: cyounkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like something with the clang wrappers. Sometimes when building `gwdbldbl.o` it only runs the preprocessor, then `ar` fails to extract the symbols, then the makefile removes the broken `gwdbldbl.o`.

If I replace `$(CPP)` with `$(CXX)` in the `makefile` it uses `clang++` and works. It seems like `$CPP` isn't defined inside `nix-shell`?

```
$ echo "$CC - $CPP - $CXX"
clang -  - clang++
```

In the clang wrappers, `clang++` works as expected, but `cpp` doesn't:

```
$ which cpp
/nix/store/8i0yaj3r82kqcdbr453wzzijnszxg4gx-clang-wrapper-7.1.0/bin/cpp

$ cpp -I.. -I../qd -O2 -DX86_64 -m64 -fno-exceptions -fno-rtti -Wno-stdlibcxx-not-found -c -o amd64/release/gwdbldbl.o gwdbldbl.cpp

$ file amd64/release/gwdbldbl.o
amd64/release/gwdbldbl.o: c program text, ASCII text

$ which clang++
/nix/store/8i0yaj3r82kqcdbr453wzzijnszxg4gx-clang-wrapper-7.1.0/bin/clang++

$ clang++ -I.. -I../qd -O2 -DX86_64 -m64 -fno-exceptions -fno-rtti -Wno-stdlibcxx-not-found -c -o amd64/release/gwdbldbl.o gwdbldbl.cpp

$ file amd64/release/gwdbldbl.o
amd64/release/gwdbldbl.o: Mach-O 64-bit object x86_64
```

I have also seen `clang` be invoked with `-E` explicitly through `make`, but I'm really having trouble understanding under what circumstances that happens.
