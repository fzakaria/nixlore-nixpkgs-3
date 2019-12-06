From: "Anders Riutta" <ariutta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doc/python: improve description of community tools
Date: Fri, 06 Dec 2019 01:18:28 +0000
Message-ID: <75074.patch.edf3b08846df@nixpkgs.nixlore.dev>
In-Reply-To: <75074@nixpkgs.nixlore.dev>
References: <75074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75074/commits/edf3b08846df5c58ac9d2251da4c95f3817bf3bc
X-GitHub-Login: ariutta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added pip2nix, nixpkgs-pytools and poetry2nix. Removed [python2nix](https://github.com/proger/python2nix), because it's been broken [since 2017](https://github.com/NixOS/nixpkgs/issues/30887) and is [still broken](https://github.com/proger/python2nix/issues/6).
---
 doc/languages-frameworks/python.section.md | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
index 1bedebd11902..273561701151 100644
--- a/doc/languages-frameworks/python.section.md
+++ b/doc/languages-frameworks/python.section.md
@@ -865,11 +865,15 @@ Note: There is a boolean value `lib.inNixShell` set to `true` if nix-shell is in
 
 ### Tools
 
-Packages inside nixpkgs are written by hand. However many tools exist in
-community to help save time. No tool is preferred at the moment.
+Packages inside nixpkgs are written by hand. However the Nix community has created many tools
+to help save time. No tool is preferred at the moment, but the following may be of interest:
 
-- [pypi2nix](https://github.com/nix-community/pypi2nix): Generate Nix expressions for your Python project. Note that [sharing derivations from pypi2nix with nixpkgs is possible but not encouraged](https://github.com/nix-community/pypi2nix/issues/222#issuecomment-443497376).
-- [python2nix](https://github.com/proger/python2nix) by Vladimir Kirillov.
+- [pypi2nix](https://github.com/nix-community/pypi2nix): generate Nix expressions for Python packages.
+- [pip2nix](https://github.com/nix-community/pip2nix): generate Nix expressions for Python packages.
+- [nixpkgs-pytools](https://github.com/nix-community/nixpkgs-pytools): tools for removing the tedious nature of creating nixpkgs derivations.
+- [poetry2nix](https://github.com/nix-community/poetry2nix): turn Poetry projects into Nix derivations without the need to actually write Nix expressions.
+
+Note that pypi2nix maintains a separate package tree from nixpkgs, so Python package derivations from pypi2nix and nixpkgs [should not be used together](https://github.com/nix-community/pypi2nix/issues/222#issuecomment-443497376). But Python package derivations from pip2nix or nixpkgs-pytools can be used together with those from nixpkgs.
 
 ### Deterministic builds
 
