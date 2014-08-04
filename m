From: "pikajude" <pikajude@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Stop binutils from trying to build on Darwin
Date: Mon, 04 Aug 2014 20:29:25 +0000
Message-ID: <3465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3465
X-GitHub-Login: pikajude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sometimes, for no reason whatsoever, my machine tries to build binutils. This happens whenever a package overrides `stdenv` to use `gccApple` (examples: redis, phantomjs). I've spoken to some other Darwin users in #nixos and some have the same problem, but some (@jwiegley as far as I know) don't.

Until someone, possibly me, can figure out the problem, this is a patch that'll unconditionally stop binutils from building on Darwin and also hopefully restricts any references to binutils to use native-darwin-cctools-wrapper.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/3465
base-commit: 74d5d24ccc73c41e08ad7b3d499641aa1c0d9ea9
