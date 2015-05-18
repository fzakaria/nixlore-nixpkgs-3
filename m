From: "thinkpad20" <thinkpad20@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] added flags/switches necessary to get openblas to compile on osx
Date: Mon, 18 May 2015 22:07:21 +0000
Message-ID: <7899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7899
X-GitHub-Login: thinkpad20
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds a few fixes to get openblas to compile on OSX:
- Dependency on `coreutils`. This contains a version of `readlink` that supports `-f`, which otherwise will throw an error.
- `MACOSX_DEPLOYMENT_TARGET=10.9`. If not set, this will throw an `ld` error.
- Using `clang` instead of `gcc` for the C compiler.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/7899
base-commit: 8be00dc71dbe409447feddc42d26bdfaf38703a4
