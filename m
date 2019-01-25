From: "ThomasMader" <ThomasMader@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: undeclared identifier '__inline_isnanl' on Darwin
Date: Fri, 25 Jan 2019 19:10:53 +0000
Message-ID: <54586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54586
X-GitHub-Login: ThomasMader
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Compiling a C file with clang fails on Darwin if `__inline_isnanl` is used.
Other `__inline_isnan*` symbols can be found which is strange because they all are in the same math.h header file provided by the MacOS SDK (https://github.com/NixOS/nixpkgs/blob/c7ab795274fab9206de81f4ad81bc544d2c9fd1b/pkgs/os-specific/darwin/apple-sdk/default.nix)

### Steps to reproduce

Insert following code into file `test.nix` and run with `nix-build test.nix`.
The compilation fails because `__inline_isnanl` can not be found.
```
let
  nixpkgsRev = "6ad1271a4c285500268f3315f3f519ff6bedb8e5";
  nixpkgs = builtins.fetchTarball "github.com/NixOS/nixpkgs/archive/${nixpkgsRev}.tar.gz";
  pkgs = import nixpkgs {};

  file = pkgs.writeText "test.cpp" ''
    // From /nix/store/gxfgp163zd6v3jzksyg6rgxdjwlxhggc-MacOS_SDK-10.10/include/math.h
    #include <math.h>
    int test1(float r)
    {
      return __inline_isnanf(r);
    }
    int test2(double r)
    {
      return __inline_isnand(r);
    }
    int test3(long double r)
    {
      return isnan(r);
    }
    int test4(long double r)
    {
      // This fails
      return __inline_isnanl(r);
    }
  '';
in
  pkgs.runCommand "compile" {} ''
    mkdir $out
    cd $out
    pwd
    ${pkgs.clang}/bin/clang -c ${file} -o $out/test.o
  ''
```
## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

 - system: `"x86_64-darwin"`
 - host os: `Darwin 17.7.0, macOS 10.13.6`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.2`
 - channels(root): `"nixpkgs-18.03-darwin"`
 - channels(thomad): `"nixpkgs-18.03-darwin"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/54586
