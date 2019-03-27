From: "deliciouslytyped" <47436522+deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] Rename default.nix to ghidra.nix
Date: Wed, 27 Mar 2019 17:58:37 +0000
Message-ID: <58453.patch.eab84511bac7@nixpkgs.nixlore.dev>
In-Reply-To: <58453@nixpkgs.nixlore.dev>
References: <58453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58453/commits/eab84511bac79464fb2c171dc5c457608ceb7f50
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/ghidra/default.nix | 57 --------------------------
 pkgs/tools/security/ghidra/ghidra.nix  | 57 ++++++++++++++++++++++++++
 2 files changed, 57 insertions(+), 57 deletions(-)
 delete mode 100644 pkgs/tools/security/ghidra/default.nix
 create mode 100644 pkgs/tools/security/ghidra/ghidra.nix

diff --git a/pkgs/tools/security/ghidra/default.nix b/pkgs/tools/security/ghidra/default.nix
deleted file mode 100644
index 1e0f75830f9f..000000000000
--- a/pkgs/tools/security/ghidra/default.nix
+++ /dev/null
@@ -1,57 +0,0 @@
-{ stdenv, fetchurl, unzip, lib, makeWrapper, autoPatchelfHook
-, openjdk11, pam
-}: let
-
-  pkg_path = "$out/lib/ghidra";
-  jdkWrapper = binName: ''
-    makeWrapper "${pkg_path}/${binName}" "$out/bin/${builtins.baseNameOf binName}" \
-      --prefix PATH : '${lib.makeBinPath [ openjdk11 ]}'
-    '';
-
-in stdenv.mkDerivation {
-
-  name = "ghidra-9.0";
-
-  src = fetchurl {
-    url = https://ghidra-sre.org/ghidra_9.0_PUBLIC_20190228.zip;
-    sha256 = "3b65d29024b9decdbb1148b12fe87bcb7f3a6a56ff38475f5dc9dd1cfc7fd6b2";
-  };
-
-  nativeBuildInputs = [
-    makeWrapper
-    autoPatchelfHook
-    unzip
-  ];
-
-  buildInputs = [
-    stdenv.cc.cc.lib
-    pam
-  ];
-
-  dontStrip = true;
-
-  installPhase = ''
-    mkdir -p "${pkg_path}"
-    cp -a * "${pkg_path}"
-  '';
-
-  postFixup = ''
-    mkdir -p "$out/bin"
-    #makeWrapper "${pkg_path}/ghidraRun" "$out/bin/ghidraRun" \
-    #  --prefix PATH : ${lib.makeBinPath [ openjdk11 ]}
-    ${lib.concatMapStrings jdkWrapper [
-        "ghidraRun" "support/analyzeHeadless" "support/buildGhidraJar"
-        "support/convertStorage" "support/dumpGhidraThreads" "support/ghidraDebug"
-        "support/pythonRun" "support/sleigh"
-        ]}
-  '';
-
-  meta = with lib; {
-    description = "A software reverse engineering (SRE) suite of tools developed by NSA's Research Directorate in support of the Cybersecurity mission";
-    homepage = "https://ghidra-sre.org/";
-    platforms = [ "x86_64-linux" ];
-    license = licenses.asl20;
-    maintainers = [ maintainers.ck3d ];
-  };
-
-}
diff --git a/pkgs/tools/security/ghidra/ghidra.nix b/pkgs/tools/security/ghidra/ghidra.nix
new file mode 100644
index 000000000000..1e0f75830f9f
--- /dev/null
+++ b/pkgs/tools/security/ghidra/ghidra.nix
@@ -0,0 +1,57 @@
+{ stdenv, fetchurl, unzip, lib, makeWrapper, autoPatchelfHook
+, openjdk11, pam
+}: let
+
+  pkg_path = "$out/lib/ghidra";
+  jdkWrapper = binName: ''
+    makeWrapper "${pkg_path}/${binName}" "$out/bin/${builtins.baseNameOf binName}" \
+      --prefix PATH : '${lib.makeBinPath [ openjdk11 ]}'
+    '';
+
+in stdenv.mkDerivation {
+
+  name = "ghidra-9.0";
+
+  src = fetchurl {
+    url = https://ghidra-sre.org/ghidra_9.0_PUBLIC_20190228.zip;
+    sha256 = "3b65d29024b9decdbb1148b12fe87bcb7f3a6a56ff38475f5dc9dd1cfc7fd6b2";
+  };
+
+  nativeBuildInputs = [
+    makeWrapper
+    autoPatchelfHook
+    unzip
+  ];
+
+  buildInputs = [
+    stdenv.cc.cc.lib
+    pam
+  ];
+
+  dontStrip = true;
+
+  installPhase = ''
+    mkdir -p "${pkg_path}"
+    cp -a * "${pkg_path}"
+  '';
+
+  postFixup = ''
+    mkdir -p "$out/bin"
+    #makeWrapper "${pkg_path}/ghidraRun" "$out/bin/ghidraRun" \
+    #  --prefix PATH : ${lib.makeBinPath [ openjdk11 ]}
+    ${lib.concatMapStrings jdkWrapper [
+        "ghidraRun" "support/analyzeHeadless" "support/buildGhidraJar"
+        "support/convertStorage" "support/dumpGhidraThreads" "support/ghidraDebug"
+        "support/pythonRun" "support/sleigh"
+        ]}
+  '';
+
+  meta = with lib; {
+    description = "A software reverse engineering (SRE) suite of tools developed by NSA's Research Directorate in support of the Cybersecurity mission";
+    homepage = "https://ghidra-sre.org/";
+    platforms = [ "x86_64-linux" ];
+    license = licenses.asl20;
+    maintainers = [ maintainers.ck3d ];
+  };
+
+}
