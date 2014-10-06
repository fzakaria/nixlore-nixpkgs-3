From: "FlorentBecker" <FlorentBecker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Optcomp (and probably other camlp4 users) does not compile with ocaml 4.02
Date: Mon, 06 Oct 2014 11:59:10 +0000
Message-ID: <4398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4398
X-GitHub-Login: FlorentBecker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At least the package ocamlPackages.ocaml_optcomp does not compile with ocaml 4.02 . This is due to its build system searching for "-I +camlp4/Camlp4Parsers" ie, camlp4 within the compiler's directory. I'm not sure where in the buildsystem stack it gets generated (optcomp itself, oasis, ocamlbuild, …) and I suspect other packages are affected.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/4398
