From: "mitchty" <mitchty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] librsync needs --std=gnu89 due to use of inline
Date: Sun, 22 Nov 2015 20:11:24 +0000
Message-ID: <11211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11211
X-GitHub-Login: mitchty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without this, if compiled with clang, all static functions do not end
up in the resultant shared library due to clang defaulting to c99.

The simple fix is to adjust CFLAGS, otherwise one needs to patch
a lot of inline's away needlessly.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/11211
base-commit: c89f058b4aeab7607936c5c9a2308dca74c0bd25
