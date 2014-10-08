From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] glibcLocales: cleaner environment handling
Date: Wed, 08 Oct 2014 16:02:28 +0000
Message-ID: <4425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4425
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- make pkgs attribute null on unsupported Darwin platform
- add setup hook to provide much-duplicated environment variable

There are still some locations where LOCALE_ARCHIVE is set manually, these are special cases not using the default builder.

This is needed to be able to install nixops on Darwin.

@edolstra @joelteon @copumpkin ? Note that this is a PR for the darwin-clang-stdenv branch.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/4425
base-commit: 811de3bfaabc39a7a7d22ba34053cfb1a2c4e219
