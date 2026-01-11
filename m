From: "ZHAO Jin-Xiang" <xiaoxiangmoe@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 027/100] z3: move python metadata check to installCheckPhase
Date: Sun, 11 Jan 2026 05:17:44 +0000
Message-ID: <478929.patch.91e5def1a671@nixpkgs.nixlore.dev>
In-Reply-To: <478929@nixpkgs.nixlore.dev>
References: <478929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478929/commits/91e5def1a671ee32951e386307177512fd44a4dd
X-GitHub-Login: DeimElias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/z3/z3/package.nix | 22 ++++++++++++++--------
 1 file changed, 14 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/z3/z3/package.nix b/pkgs/by-name/z3/z3/package.nix
index a8afcef35c90..0ac84f36d3ae 100644
--- a/pkgs/by-name/z3/z3/package.nix
+++ b/pkgs/by-name/z3/z3/package.nix
@@ -147,14 +147,20 @@ stdenv.mkDerivation (finalAttrs: {
     "z3"
   ];
 
-  postInstallCheck = lib.optionalString pythonBindings ''
-    PYTHONPATH="$python/${python3Packages.python.sitePackages}:$PYTHONPATH" \
-      ${python3Packages.python.pythonOnBuildForHost.interpreter} - <<'PY'
-    import importlib.metadata
-    import z3
-
-    assert importlib.metadata.version("z3-solver") == ".".join(map(str, z3.get_version()))
-    PY
+  installCheckPhase = ''
+    runHook preInstallCheck
+
+    ${lib.optionalString pythonBindings ''
+      PYTHONPATH="$python/${python3Packages.python.sitePackages}:$PYTHONPATH" \
+        ${python3Packages.python.pythonOnBuildForHost.interpreter} - <<'PY'
+      import importlib.metadata
+      import z3
+
+      assert importlib.metadata.version("z3-solver") == ".".join(map(str, z3.get_version()))
+      PY
+    ''}
+
+    runHook postInstallCheck
   '';
 
   outputs = [
