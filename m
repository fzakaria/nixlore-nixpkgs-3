From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] coq: add ocamlPackages in passthru
Date: Wed, 17 Oct 2018 11:31:26 +0000
Message-ID: <48617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48617
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Some package depending on Coq might need OCaml packages that are not the ones Coq is depending on but they still need to come from the same package set (same OCaml version).

Mitigates coq/coq#8227 (in Coq's `default.nix` we have only `ocamlPackages` as a passthru attribute, not `ocaml`,  `camlp5`, `findlib` and `num`).

###### Things done

I only tested that the expression is evaluated correctly.

cc @vbgl

---
GitHub: https://github.com/NixOS/nixpkgs/pull/48617
base-commit: 7dea8e403e5540d1c1fe1b5f1003f81bb0971eb5
