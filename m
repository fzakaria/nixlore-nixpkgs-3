From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_0/1]_ghc:_don=E2=80=99t_add_libiconv_automatically?=
Date: Mon, 03 Dec 2018 14:27:01 +0000
Message-ID: <51455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51455
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ghc needs it to fail to correctly detect it for later. GHC uses autoconf to detect whether "-liconv" is needed. The test tries a test program that needs libiconv to work. If the test fails, libiconv is added to all LDFLAGS that GHC compiles. We want this to happen so that GHC works outside of Nix's cc-wrapper! So, this PR adds ```dontAddExtraLibs``` that tells cc-wrapper to not add extra libraries. I've added a short description in the docs explaining the situation as well.

Fixes #46814.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/51455
base-commit: a9d153633e15a38a661be91f81cfbd22d0c49be6
