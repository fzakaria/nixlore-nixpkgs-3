From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] coq_8_5: New expression
Date: Fri, 24 Apr 2015 16:53:03 +0000
Message-ID: <7539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7539
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a pull request because right now, the `ssreflect` build fails with:

```
coqmktop -coqlib `coqtop -where` -o bin/ssrcoq.byte src/ssrmatching.cmo src/ssreflect.cmo
File "/private/var/folders/4j/br7bdhjx4b384_snb2087gt00000gn/T/nix-build-coq-ssreflect-1.5-8.5b2.drv-0/coqmain34d478.ml", line 1:
Error: Cannot find file threads.cma
Makefile.coq:262: recipe for target 'bin/ssrcoq.byte' failed
```

I've been unable to determine if this is a problem with how Coq 8.5 is being built, or if it's an incompatibility on Darwin of some kind.  Requesting help from others who know OCaml better...

---
GitHub: https://github.com/NixOS/nixpkgs/pull/7539
base-commit: de808ae79fcdabe461ab220626b3a2dbd2e0b050
