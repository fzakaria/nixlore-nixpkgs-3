From: "gitfoxi" <gitfoxi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: musl missing dynamic-linking
Date: Sun, 28 Jun 2015 14:17:24 +0000
Message-ID: <8543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8543
X-GitHub-Login: gitfoxi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This derivation isn't usable because it looses track of a key file. `/lib/ld-musl-x86_64.so.1` has to be available. Otherwise anything built with `musl-gcc` will fail to run with the mysterious `-bash: ./a.out: No such file or directory` error.

This might present a particular problem for `nix` since it has to be an absolute path to the interpreter. Anything built with `musl-gcc` will need it's interpreter set to the absolute path of `ld-musl*.so.1` in the nix store.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/8543
