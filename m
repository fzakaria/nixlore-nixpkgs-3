From: "sorokin" <sorokin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: missing commands: gcov, gcc-ar, gcc-ranlib and others
Date: Wed, 29 Apr 2020 02:55:15 +0000
Message-ID: <86272.c620963557@nixpkgs.nixlore.dev>
In-Reply-To: <86272@nixpkgs.nixlore.dev>
References: <86272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86272#issuecomment-620963557
X-GitHub-Login: sorokin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for your suggestion. I didn't know I can refer to unwrapped gcc as gcc.cc. I think now I can configure my environment correctly.

Using gcc.cc instead of gcc fixes the problem with gcov program. gcov is installed correctly now. Unfortunately g++ form unwrapped gcc doesn't work (somewhat expectedly). Compiling a simple hello world program prints this linker error:
```
$ LANG=en_US g++ main.cpp 
/nix/store/ajrrkivdfvp8dp4vdg5hp1h5hblmanc9-binutils-2.31.1/bin/ld: cannot find crt1.o: No such file or directory
/nix/store/ajrrkivdfvp8dp4vdg5hp1h5hblmanc9-binutils-2.31.1/bin/ld: cannot find crti.o: No such file or directory
collect2: error: ld returned 1 exit status
```

If I build system with both gcc.cc and gcc the same linker error remains. Quick googling showed a thing called package priority. I'll take a look at it. I think using priorities I can configure my system in a way both g++ and gcov work.

In any case I believe the user experience can be improved here. As a user I believe the best name for the package is gcc and it should provide both wrapped gcc/g++ and gcov.
