From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/73] python3Packages.pykoplenti: unpin pycryptodome
Date: Mon, 28 Dec 2026 20:15:06 +0000
Message-ID: <608646.patch.6cb7988e9ab6@nixpkgs.nixlore.dev>
In-Reply-To: <608646@nixpkgs.nixlore.dev>
References: <608646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608646/commits/6cb7988e9ab692f636b6758d3c360452e788072a
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pykoplenti/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pykoplenti/default.nix b/pkgs/development/python-modules/pykoplenti/default.nix
index 2dfc5f05b40c..cd1c9e783243 100644
--- a/pkgs/development/python-modules/pykoplenti/default.nix
+++ b/pkgs/development/python-modules/pykoplenti/default.nix
@@ -22,7 +22,10 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-ykTM87YP5M839x4XmpcktLtuCRMo0dQzL2TK5OXDDzk=";
   };
 
-  pythonRelaxDeps = [ "pydantic" ];
+  pythonRelaxDeps = [
+    "pycryptodome"
+    "pydantic"
+  ];
 
   build-system = [ hatchling ];
 
