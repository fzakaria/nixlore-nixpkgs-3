From: "harpalus-honestus" <harpalus-honestus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Upgrade to 17.09 fails because of broken package guile-xcb
Date: Sun, 26 Nov 2017 14:35:40 +0000
Message-ID: <32077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32077
X-GitHub-Login: harpalus-honestus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
When trying to upgrade a machine on channel 17.03 to channel 17.09, `nixpkgs.config.allowBroken` has to be set to `true`, because guile-xcb is marked as broken. The build fails (see below). On unstable, the package builds.
```
;;; compiling /nix/store/rpppll0m4aq00vjhkhq5yx23l2mks0pd-guile-2.2.0/bin/guild
;;; WARNING: compilation of /nix/store/rpppll0m4aq00vjhkhq5yx23l2mks0pd-guile-2.2.0/bin/guild failed:
;;; ERROR: failed to create path for auto-compiled file "/nix/store/rpppll0m4aq00vjhkhq5yx23l2mks0pd-guile-2.2.0/bin/guild"
Backtrace:
          18 (apply-smob/1 #<catch-closure 713100>)
In ice-9/boot-9.scm:
    710:2 17 (call-with-prompt _ _ #<procedure default-prompt-handle?>)
In ice-9/eval.scm:
    619:8 16 (_ #(#(#<directory (guile-user) 7cf1e0>)))
    155:9 15 (_ _)
In srfi/srfi-1.scm:
    640:9 14 (for-each #<procedure 803c40 at scripts/compile.scm:24?> ?)
In scripts/compile.scm:
   251:26 13 (_ _)
In system/base/target.scm:
     57:6 12 (with-target _ _)
In system/base/compile.scm:
    152:6 11 (compile-file _ #:output-file _ #:from _ #:to _ #:env _ ?)
     43:4 10 (call-once _)
In ice-9/boot-9.scm:
    846:4  9 (with-throw-handler _ _ _)
In system/base/compile.scm:
    59:11  8 (_)
   155:11  7 (_ #<closed: file 9dd540>)
   235:18  6 (read-and-compile #<input: xcb/xml/xproto.xml 13> #:from ?)
   183:32  5 (compile-fold (#<procedure compile-scheme (exp env ?> ?) ?)
In language/xml-xcb/compile-scheme.scm:
    31:14  4 (compile-scheme (error (@ (number "1") (name "R?")) # ?) ?)
    591:2  3 (top-level-match _ _)
    591:2  2 (failure)
    591:2  1 (failure)
In ice-9/boot-9.scm:
   757:25  0 (dispatch-exception _ _ _)
ice-9/boot-9.scm:757:25: In procedure dispatch-exception:
ice-9/boot-9.scm:757:25: Throw to key `vm-error' with args `(vm-run "Wrong number of values 
returned to continuation (expected ~a)" (1))'.
make: *** [Makefile:1016: xcb/xml/xproto.go] Error 1
  CC       igt_debugfs.lo
builder for ‘/nix/store/7ra0nap0l0mjr1lhbkrkfz7l73r810ij-guile-xcb-1.3.drv’ failed with exit code 2
```
### Steps to reproduce
`nixos-channel --add https://nixos.org/channels/nixos-17.09 nixos`
`nixos-channel --update`
set `nixpkgs.config.allowBroken=true;`
`nixos-rebuild switch --upgrade`

## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.46, NixOS, 17.03.1947.d77e0969a7 (Gorilla)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 1.11.14`
 - channels(root): `"nixos-17.03.1947.d77e0969a7"`
 - channels(user): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

Tagging @vyp as per suggestion by grahamc.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/32077
