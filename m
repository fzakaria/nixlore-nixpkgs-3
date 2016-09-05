From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ecl: add gcc into wrapper PATH
Date: Mon, 05 Sep 2016 18:12:28 +0000
Message-ID: <18324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18324
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This change allows ecl to compile using gcc, e.g.

/tmp$ cat hello.lisp
(princ "Hello world!")
(terpri)
(quit)

/tmp$ ecl -norc -eval '(progn (compile-file "hello.lisp" :system-p t) (c::build-program "hello" :lisp-files (list "hello.o")) (quit))'
;;; Loading #P"/nix/store/x8l8zk3z0cvvim2llcr4jv0cpp3wsqp3-ecl-16.1.2/lib/ecl-16.1.2/cmp.fas"
;;;
;;; Compiling hello.lisp.
;;; OPTIMIZE levels: Safety=2, Space=0, Speed=3, Debug=0
;;;
;;; End of Pass 1.
;;; Finished compiling hello.lisp.
;;;

/tmp$ ./hello 
Hello world!
###### Things done
- [X] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [X] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

otherwise the native gcc based compiler does not work

---
GitHub: https://github.com/NixOS/nixpkgs/pull/18324
base-commit: 6ee4fd834fd45eed252de0f43033ffa0bfa19b9e
