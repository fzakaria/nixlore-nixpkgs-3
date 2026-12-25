From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/37] python3Packages.flit-gettext: pin to flit-core 3.x
Date: Fri, 25 Dec 2026 15:54:47 +0000
Message-ID: <607269.patch.a2fd32fd6312@nixpkgs.nixlore.dev>
In-Reply-To: <607269@nixpkgs.nixlore.dev>
References: <607269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607269/commits/a2fd32fd6312b3d7a18169337cb300684dd4eb4f
X-GitHub-Login: curoky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/flit-gettext/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/flit-gettext/default.nix b/pkgs/development/python-modules/flit-gettext/default.nix
index 255e49f94976..5158623e365c 100644
--- a/pkgs/development/python-modules/flit-gettext/default.nix
+++ b/pkgs/development/python-modules/flit-gettext/default.nix
@@ -6,6 +6,7 @@
 
   # build-system
   flit-scm,
+  flit-core_3,
   wheel,
 
   # dependencies
@@ -37,6 +38,7 @@ buildPythonPackage rec {
   ];
 
   nativeBuildInputs = [
+    flit-core_3
     flit-scm
     wheel
   ];
