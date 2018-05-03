From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 032/100] pdf-quench: no manual shebang patch
Date: Thu, 03 May 2018 11:23:47 +0000
Message-ID: <39917.patch.75294bce4595@nixpkgs.nixlore.dev>
In-Reply-To: <39917@nixpkgs.nixlore.dev>
References: <39917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39917/commits/75294bce459566bc1a8bfc3d2959f5ca8006ad8a
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/pdf-quench/default.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/misc/pdf-quench/default.nix b/pkgs/applications/misc/pdf-quench/default.nix
index 5b80fb161224..291ab241b084 100644
--- a/pkgs/applications/misc/pdf-quench/default.nix
+++ b/pkgs/applications/misc/pdf-quench/default.nix
@@ -12,17 +12,17 @@ pythonPackages.buildPythonApplication rec {
   };
 
   nativeBuildInputs = [ wrapGAppsHook ];
-  buildInputs = with pkgs; [ gtk3 gobjectIntrospection goocanvas2 (poppler.override { introspectionSupport = true; }) ];
+  buildInputs = with pkgs; [
+    gtk3
+    gobjectIntrospection
+    goocanvas2
+    (poppler.override { introspectionSupport = true; })
+  ];
   propagatedBuildInputs = with pythonPackages; [ pygobject3 pypdf2 ];
 
-  dontBuild = true;
+  format = "other";
   doCheck = false;
 
-  postPatch = ''
-    substituteInPlace src/pdf_quench.py \
-      --replace /usr/bin/python "${pythonPackages.python}/bin/python"
-    '';
-
   installPhase = ''
     install -D -T -m 755 src/pdf_quench.py $out/bin/pdf-quench
   '';
