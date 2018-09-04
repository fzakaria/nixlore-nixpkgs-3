From: "smaret" <smaret@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gfortran wrapper adds a number of unused arguments on Darwin
Date: Tue, 04 Sep 2018 14:50:32 +0000
Message-ID: <46044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46044
X-GitHub-Login: smaret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

On Darwin the `gfortran` wrapper adds a number of unused arguments that are passed along to `clang`. `clang` displays a warning for each of these arguments:
```
$ gfortran hello.f90
f951: Avertissement: l'option de la ligne de commande « -Wformat=1 » est valable pour C/C++/ObjC/ObjC++ mais pas pour Fortran
f951: Avertissement: l'option de la ligne de commande « -Wformat-security » est valable pour C/C++/ObjC/ObjC++ mais pas pour Fortran
clang-5.0: warning: argument unused during compilation: '-D _FORTIFY_SOURCE=2' [-Wunused-command-line-argument]
clang-5.0: warning: argument unused during compilation: '-fstack-protector-strong' [-Wunused-command-line-argument]
clang-5.0: warning: argument unused during compilation: '--param ssp-buffer-size=4' [-Wunused-command-line-argument]
clang-5.0: warning: argument unused during compilation: '-fno-strict-overflow' [-Wunused-command-line-argument]
clang-5.0: warning: argument unused during compilation: '-idirafter /nix/store/7zcsy4dhx1zcibmqjjnghcmd296bp4ii-Libsystem-osx-10.11.6/include' [-Wunused-command-line-argument]
clang-5.0: warning: argument unused during compilation: '-idirafter /nix/store/jrz4jlmjx0yycljlwc6rkr1i0v161zal-gfortran-7.3.0/lib/gcc/x86_64-apple-darwin/7.3.0/include-fixed' [-Wunused-command-line-argument]
clang-5.0: warning: argument unused during compilation: '-isystem /nix/store/qjmqrzk8nhn5maa093fhl3finczz72lw-libc++-5.0.2/include' [-Wunused-command-line-argument]
clang-5.0: warning: argument unused during compilation: '-isystem /nix/store/jd065p28z3ar0q6nljz479f9mm35v5qn-libc++abi-5.0.2/include' [-Wunused-command-line-argument]
clang-5.0: warning: argument unused during compilation: '-isystem /nix/store/llafcziny4071gkahynh9348yqfwvych-compiler-rt-5.0.2-dev/include' [-Wunused-command-line-argument]
clang-5.0: warning: argument unused during compilation: '-F/nix/store/2cf0hbdgyixp2jl3k6l5mdg15pvkn8ah-CF-osx-10.10.5/Library/Frameworks' [-Wunused-command-line-argument]
clang-5.0: warning: argument unused during compilation: '-isystem /nix/store/qjmqrzk8nhn5maa093fhl3finczz72lw-libc++-5.0.2/include' [-Wunused-command-line-argument]
clang-5.0: warning: argument unused during compilation: '-isystem /nix/store/jd065p28z3ar0q6nljz479f9mm35v5qn-libc++abi-5.0.2/include' [-Wunused-command-line-argument]
clang-5.0: warning: argument unused during compilation: '-isystem /nix/store/llafcziny4071gkahynh9348yqfwvych-compiler-rt-5.0.2-dev/include' [-Wunused-command-line-argument]
clang-5.0: warning: argument unused during compilation: '-F/nix/store/2cf0hbdgyixp2jl3k6l5mdg15pvkn8ah-CF-osx-10.10.5/Library/Frameworks' [-Wunused-command-line-argument]
clang-5.0: warning: argument unused during compilation: '-isystem /nix/store/qjmqrzk8nhn5maa093fhl3finczz72lw-libc++-5.0.2/include' [-Wunused-command-line-argument]
clang-5.0: warning: argument unused during compilation: '-isystem /nix/store/jd065p28z3ar0q6nljz479f9mm35v5qn-libc++abi-5.0.2/include' [-Wunused-command-line-argument]
clang-5.0: warning: argument unused during compilation: '-isystem /nix/store/llafcziny4071gkahynh9348yqfwvych-compiler-rt-5.0.2-dev/include' [-Wunused-command-line-argument]
clang-5.0: warning: argument unused during compilation: '-F/nix/store/2cf0hbdgyixp2jl3k6l5mdg15pvkn8ah-CF-osx-10.10.5/Library/Frameworks' [-Wunused-command-line-argument]
```
This makes the build log of some packages extremely large, and in turn it can cause [build failures on Hydra](https://hydra.nixos.org/build/80560562) because of the log size limit is exceeded.

/cc #45961

### Steps to reproduce
```sh
cat <<EOF > hello.f90
program hello
  print *, "Hello World!"
end program hello
EOF
nix-shell -p gfortran --command "gfortran hello.f90"
```
## Technical details

 - system: `"x86_64-darwin"`
 - host os: `Darwin 17.7.0, macOS 10.13.6`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.1`
 - channels(smaret): `"nixpkgs-18.09pre151052.4477cf04b67"`
 - nixpkgs: `/Users/smaret/Documents/Software/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/46044
