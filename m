From: "ibor" <ibor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] js_of_ocaml: fix jbuild (explicitly call bash)
Date: Sun, 24 Sep 2017 18:55:25 +0000
Message-ID: <29749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29749
X-GitHub-Login: ibor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ocamlPackages.js_of_ocaml-3.0.0 currently fails to build because bash is not called properly.
The patch fixes jbuild to explicitly call generate_stubs.sh via bash.

BTW: Modifying generate_stubs.sh's shebang (#!/bin/bash -> #!/usr/bin/env bash ) did not help.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/29749
base-commit: ec075b40ec5127cd1dc42601309e32254c00a993
