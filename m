From: "ThomasMader" <ThomasMader@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Updating, fixing and improving dmd
Date: Sat, 29 Jul 2017 15:59:58 +0000
Message-ID: <27743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27743
X-GitHub-Login: ThomasMader
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the continuation of https://github.com/NixOS/nixpkgs/pull/11327.

It contains the following changes:
- Updated to newest version of dmd (2.075.1).
- Fetch source archives from GitHub because the archives on the dlang.org homepage have missing files. (see https://issues.dlang.org/show_bug.cgi?id=17517)
- Added a checkPhase to test the runtime and standard libraries.
- Added curl dependency because the Standard Library Phobos needs it.
- Added tzdata dependency because the datetime/timezone implementation in Phobos needs it.
- Compile with -fPIC to fix problems with binutils >= 2.28.
- Added shared library to output for Linux.
- Added manpages to output.
- Updating meta information.
- Unified the current version and bootstrap version derivation code.

- Built on platform(s)
   - [X] NixOS
   - [X] macOS

---
GitHub: https://github.com/NixOS/nixpkgs/pull/27743
base-commit: cc1c817fdc8b8d48a69722518d1e923e8b648b92
