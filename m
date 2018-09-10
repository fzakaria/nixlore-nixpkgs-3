From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: parallel: cleanup
Date: Mon, 10 Sep 2018 11:13:03 +0000
Message-ID: <46476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46476
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Noticed build failure in derivation using parallel (the attribute/project name), and looking at it:

* Wut re:trailing slash for line continuation that doesn't continue
* Not wrapped properly: shebang isn't patched so fails since no /usr/bin/env in sandbox.

### Steps to reproduce



## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/46476
