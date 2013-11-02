From: "nougad" <nougad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ld on MacOS X 10.9 doesn't accept -E and -rpath options anymore
Date: Sat, 02 Nov 2013 13:16:40 +0000
Message-ID: <1157.c27621725@nixpkgs.nixlore.dev>
In-Reply-To: <1157@nixpkgs.nixlore.dev>
References: <1157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1157#issuecomment-27621725
X-GitHub-Login: nougad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, I'm completely new to nix. So I only installed a few packages. GHC-7.6.3 and lua-5.2.2 fails for me.

I tried to apply the patch but still fails:
```
$ cd /nix/store/mxl4lhgzgvc65fgah7mk0aaq17y1pyc1-nixpkgs-13.10pre35413.86443f4/nixpkgs/pkgs/development/compilers/ghc
$ patch < /tmp/da09c4043a53e351f2956912008f0737423d0e91.patch
patching file 7.4.2.nix
patching file 7.6.3.nix
patching file head.nix
$ nix-env -i ghc-7.6.3
...
  LD libraries/ghc-prim/dist-install/build/HSghc-prim-0.3.0.0.o
ld: -rpath can only be used when creating a dynamic final linked image
make[1]: *** [libraries/ghc-prim/dist-install/build/HSghc-prim-0.3.0.0.o] Error 1
```
problem for lua-5.2.2:
```
$ nix-env -i lua-5.2.2
...
building lua
gcc -o lua   lua.o liblua.a -lm -Wl,-E -ldl -lreadline
ld: unknown option: -E
collect2: ld returned 1 exit status
```
