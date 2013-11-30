From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] patchShebangs: rewrite ".../bin/env python" to /nix/store/.../python
Date: Sat, 30 Nov 2013 10:24:44 +0000
Message-ID: <1302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1302
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently "/usr/bin/env python" is rewritten to "/nix/store/.../env
python". That doesn't really improve anything because the interpreter
still have to be located in $PATH at runtime. The result is that many
nix package expressions do .../bin/env fixup themselves.

Instead of everyone having to do this patching locally, add the
functionality to the standard environment patchShebangs function so that
everyone can benefit.

WARNING: Rebuilds everything. (Merge to stdenv-updates?)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/1302
base-commit: 1b5422d611686ade43ed88cbd6520fa5173f20b6
