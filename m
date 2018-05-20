From: "bgamari" <bgamari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Guidance for packaging packages providing Python bindings
Date: Sun, 20 May 2018 20:25:56 +0000
Message-ID: <40835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40835
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Packages like `kicad` and `notmuch` are currently rather awkward in that they are C/C++ programs, but provide Python bindings. Currently there is no documentation in the `nixpkgs` users guide offering guidance on how these packages should be packaged. Given that these bindings are currently quite hard to use in scripts (requiring that the user manually set `PYTHONPATH` appropriately), it seems this should change.

The documentation should answer this question: How does one package a package such that, for instance, `nix run nixpkgs.notmuch -c python -c 'import notmuch'` will actually work?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/40835
