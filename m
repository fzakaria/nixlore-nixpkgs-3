From: "thufschmitt" <thufschmitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?attribute_=E2=80=98dfVersion=E2=80=99_missing_while_evaluating_?= =?utf-8?q?dwarf=5Ffortress?=
Date: Thu, 17 Mar 2016 08:27:35 +0000
Message-ID: <13985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13985
X-GitHub-Login: thufschmitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Basic info

To make sure that we are on the same page:
- Kernel: Linux ansegisel 4.4.2 #1-NixOS SMP Wed Feb 17 20:31:25 UTC 2016 x86_64 GNU/Linux
- System: NixOS 16.09pre-git
- Nix version: 1.11.2
- Nixpkgs version: 16.09pre-git (or any checkout from d3b62c)
## Describe your issue here

When nix tries to evaluate the `dwarf_fortress` derivation (ie when trying to install it, to use nox, to run nix-env -i foo, ...), it fails with the error

```
attribute ‘dfVersion’ missing, at /home/regnat/.nix-defexpr/local/pkgs/games/dwarf-fortress/wrapper/default.nix:39:20
```
### Expected result

Anything not failing
### Actual result

Full backtrace : 

```
error: while evaluating the attribute ‘dwarf-fortress.override’ at /home/regnat/.nix-defexpr/local/pkgs/games/dwarf-fortress/default.nix:16:5:
while evaluating ‘callPackageWith’ at /home/regnat/.nix-defexpr/local/lib/customisation.nix:93:35, called from /home/regnat/.nix-defexpr/local/pkgs/games/dwarf-fortress/default.nix:16:22:
while evaluating ‘makeOverridable’ at /home/regnat/.nix-defexpr/local/lib/customisation.nix:54:24, called from /home/regnat/.nix-defexpr/local/lib/customisation.nix:97:8:
while evaluating anonymous function at /home/regnat/.nix-defexpr/local/pkgs/games/dwarf-fortress/wrapper/default.nix:1:1, called from /home/regnat/.nix-defexpr/local/lib/customisation.nix:56:12:
while evaluating anonymous function at /home/regnat/.nix-defexpr/local/pkgs/games/dwarf-fortress/wrapper/default.nix:39:17, called from /home/regnat/.nix-defexpr/local/pkgs/games/dwarf-fortress/wrapper/default.nix:39:8:
attribute ‘dfVersion’ missing, at /home/regnat/.nix-defexpr/local/pkgs/games/dwarf-fortress/wrapper/default.nix:39:20
```
### Steps to reproduce

```
nix-env -i foo
```

Cc @abbradar

---
GitHub: https://github.com/NixOS/nixpkgs/issues/13985
