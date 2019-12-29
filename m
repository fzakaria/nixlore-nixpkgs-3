From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: OpenSC is not reproducible
Date: Sun, 29 Dec 2019 22:58:45 +0000
Message-ID: <76665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76665
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Building the same source code of OpenSC twice does not yield the same result

**To Reproduce**
Steps to reproduce the behavior:
1. `nix-build '<nixpkgs>' -A opensc --check`

**Expected behavior**
The check succeeds

**Additional context**
This was [fixed upstream](https://github.com/OpenSC/OpenSC/pull/1839) in 0.20.0, released today. I checked that with that version (https://github.com/NixOS/nixpkgs/compare/master...raboof:opensc-0.20.0) it indeed now builds successfully, but I'm not sure how to reliably test that it also still works.

cc @erictapen

---
GitHub: https://github.com/NixOS/nixpkgs/issues/76665
