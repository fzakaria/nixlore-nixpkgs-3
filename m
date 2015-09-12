From: "pikajude" <pikajude@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] Merge Ruby versions into one file
Date: Sat, 12 Sep 2015 21:58:31 +0000
Message-ID: <9834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9834
X-GitHub-Login: pikajude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This makes adding new Ruby versions a bit easier and less copy-paste-y, in the style of PHP.

Effective changes:
- `--without-tk` and `--without-tcl` have been removed from my (unused) version of 1.8.7 as the configure script doesn't recognize them.

There is one TODO in the code regarding the new derivation for 1.8.7, which needs autoconf to build when it didn't before. I'm not sure why this is, and I can't build old 1.8.7 on my laptop at all because `missing.h` conflicts with a bunch of Libsystem stuff.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/9834
base-commit: 5aa066a9429afa801b08f6fae9ab1a82094249e1
