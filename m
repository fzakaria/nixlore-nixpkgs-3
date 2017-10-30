From: "1pakch" <1pakch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: glibc executables are not the first output and are hard to find
Date: Mon, 30 Oct 2017 17:10:26 +0000
Message-ID: <30984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30984
X-GitHub-Login: 1pakch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The output layout of `glibc` package contradicts the [section 4.4 of the manual](https://nixos.org/nixpkgs/manual/#idm140737318512832) which suggests that the executables provided by the package (such as `ldd` in case of `glibc`) should be accessible via the main package (e.g. `"${pkgs.glibc}/bin/ldd"`):

> By convention, the first output should contain the executable programs provided by the package as that output is used by Nix in string conversions, allowing references to binaries like ${pkgs.perl}/bin/perl to always work. 

In `glibc` package one has https://github.com/NixOS/nixpkgs/blob/a0b50eab599005127476e7b3b4ae8bd2d363091b/pkgs/development/libraries/glibc/common.nix#L123

so that `ldd` and the other executables are not in the main output
```
~/r/nixpkgs-fork> readlink -e (which ldd)
/nix/store/rk8jv9r9sjc1pz9lkbyj67cj3h0szzhy-glibc-2.25-49-bin/bin/ldd
```
and are somewhat non-trivial to find
```
nix-repl> "${pkgs.glibc}"
"/nix/store/xzx1bv1d7z4mgg6sg6ly0jx609qvka4x-glibc-2.25-49"
nix-repl> "${pkgs.glibc.out}"
"/nix/store/xzx1bv1d7z4mgg6sg6ly0jx609qvka4x-glibc-2.25-49"
nix-repl> "${pkgs.glibc.bin}"
"/nix/store/rk8jv9r9sjc1pz9lkbyj67cj3h0szzhy-glibc-2.25-49-bin"
nix-repl> "${pkgs.glibc.bin.out}"
"/nix/store/xzx1bv1d7z4mgg6sg6ly0jx609qvka4x-glibc-2.25-49"
```
especially because the layout contradicts the documentation.

@edolstra

---
GitHub: https://github.com/NixOS/nixpkgs/issues/30984
