From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdePackages.kalgebra: add missing kirigami-addons dependency
Date: Thu, 17 Dec 2026 14:01:47 +0000
Message-ID: <603779.patch.7e2f70c6db90@nixpkgs.nixlore.dev>
In-Reply-To: <603779@nixpkgs.nixlore.dev>
References: <603779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603779/commits/7e2f70c6db9031285052ac615df0acbd296d4a13
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #603627.

(cherry picked from commit 038af55e8a0408eda135e099b024c8b3d7ef3c07)
---
 pkgs/kde/gear/kalgebra/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/kde/gear/kalgebra/default.nix b/pkgs/kde/gear/kalgebra/default.nix
index 1b3cd47fc93e..da42972d15de 100644
--- a/pkgs/kde/gear/kalgebra/default.nix
+++ b/pkgs/kde/gear/kalgebra/default.nix
@@ -2,6 +2,7 @@
   mkKdeDerivation,
   qtsvg,
   qtwebengine,
+  kirigami-addons,
   ncurses,
   readline,
 }:
@@ -11,6 +12,8 @@ mkKdeDerivation {
   extraBuildInputs = [
     qtsvg
     qtwebengine
+    # used by mobile frontend
+    kirigami-addons
     ncurses
     readline
   ];
