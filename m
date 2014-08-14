From: "errge" <errge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Merge 3 runtime zlibs to 1
Date: Thu, 14 Aug 2014 00:46:55 +0000
Message-ID: <3584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3584
X-GitHub-Login: errge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There were 3 zlibs laying around in case of linux:
- 1 used by gcc (for JAR handling in the Java frontend),
- 1 used by stdenv other tools (e.g. binutils),
- 1 for the rest of the system.

This was because of some knot-tying issues in the stage/round logic in
the linux specific pure stdenv builder.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/3584
base-commit: 59291fdbf4e26a2b09a1d39a0582a874d78d6797
