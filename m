From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Execline replace bash wrapper
Date: Mon, 14 Oct 2019 15:18:37 +0000
Message-ID: <71129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71129
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Followup to the issue raised in https://github.com/NixOS/nixpkgs/commit/b64d25c44782027414509460c1900646dee57db1#commitcomment-35482293 cc @luke-clifton.

It solves the problem of having the intermediate script invoke bash, just to execute execline. 

This does *not* solve the macOS problem with nested shebangs, but it provides an option to disable the `execlineb` wrapper (`execline.override { execlineb-with-builtins = false; }`) to work around that in the meantime.

Sorry for the crappy diff, it’s mainly because I indented the original expression; the original derivation is unchanged.

Tested the resulting `execlineb` wrapper manually.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/71129
base-commit: f7e558e0cdb3eea6e5ab3f819ed47aac52911184
