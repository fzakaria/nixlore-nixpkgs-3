From: "errge" <errge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Lnxstdenv refactor
Date: Thu, 14 Aug 2014 15:38:02 +0000
Message-ID: <3591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3591
X-GitHub-Login: errge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Refactor the pkgs/stdenv/linux/default.nix staging logic to be more easy to read and shorter.

Then I reformulated my former zlib pull request (#3584) on top of this to demonstrate that the new version is easier to change and it's easier to review changes on the new version.

This is essential, because to properly fix #3548, I'll introduce two more stages which would've made the new file even more complex and therefore the code review a hell.

Please note that the first commit doesn't changes the derivation/output hash at all, therefore we know that the refactoring is sound, then I add the zlib change in a separate commit, so the refactoring stays clean.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/3591
base-commit: 5c53f22492511d1d8de46ecd8f11fca20f1287fd
