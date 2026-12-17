From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/12] python3Packages.unstructured: unpin rapidfuzz
Date: Thu, 17 Dec 2026 22:36:34 +0000
Message-ID: <603980.patch.9214fb65ec3e@nixpkgs.nixlore.dev>
In-Reply-To: <603980@nixpkgs.nixlore.dev>
References: <603980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603980/commits/9214fb65ec3e41144849a920b86b18cec77497d7
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261217223634.PQJUTS6vrCE4fjHnora6DzcEViELCu07zpd56aRoVsA@z>

---
 pkgs/development/python-modules/unstructured/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/unstructured/default.nix b/pkgs/development/python-modules/unstructured/default.nix
index fa80795669b2..1464e897e1fa 100644
--- a/pkgs/development/python-modules/unstructured/default.nix
+++ b/pkgs/development/python-modules/unstructured/default.nix
@@ -92,7 +92,10 @@ buildPythonPackage (finalAttrs: {
 
   build-system = [ hatchling ];
 
-  pythonRelaxDeps = [ "installer" ];
+  pythonRelaxDeps = [
+    "installer"
+    "rapidfuzz"
+  ];
 
   dependencies = [
     beautifulsoup4
