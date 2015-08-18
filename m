From: "Mathnerd314" <Mathnerd314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] overrideDerivation: fix meta handling
Date: Tue, 18 Aug 2015 00:22:58 +0000
Message-ID: <9312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9312
X-GitHub-Login: Mathnerd314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I checked a few uses of overrideDerivation; the majority did not change at all, while the ones that had `builder = {bash}/bin/sh` became `builder = {bash}/bin/bash` (i.e. `stdenv.shell`). But there could be some breakage.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/9312
base-commit: 53c60a0ce401d281d80b582b8e0c755587ee2033
