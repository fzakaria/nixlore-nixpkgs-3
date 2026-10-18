From: "Loong" <git@loongw.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] maa-assistant-arknights: drop beta and inline install checks
Date: Sun, 18 Oct 2026 21:40:22 +0000
Message-ID: <575756.patch.62ad0de1f2ce@nixpkgs.nixlore.dev>
In-Reply-To: <575756@nixpkgs.nixlore.dev>
References: <575756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575756/commits/62ad0de1f2cef675a25b3e69e40e1fd0dc752ee8
X-GitHub-Login: wangl-cc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261018214022.Ge_BH835rCxiKWaPADKnWIcx0cNrGPtwGVmqsIKu8KQ@z>

---
 .../ma/maa-assistant-arknights/package.nix    | 29 ++-----------------
 .../ma/maa-assistant-arknights/pin.json       | 20 ++++---------
 .../ma/maa-assistant-arknights/update.sh      | 15 ++--------
 3 files changed, 10 insertions(+), 54 deletions(-)

diff --git a/pkgs/by-name/ma/maa-assistant-arknights/package.nix b/pkgs/by-name/ma/maa-assistant-arknights/package.nix
index 7c67957883a5..d909ebb2d1a3 100644
--- a/pkgs/by-name/ma/maa-assistant-arknights/package.nix
+++ b/pkgs/by-name/ma/maa-assistant-arknights/package.nix
@@ -7,11 +7,9 @@
   boost,
   cmake,
   nlohmann_json,
-  python3,
   onnxruntime,
   opencv,
   zlib,
-  isBeta ? false,
   cudaSupport ? config.cudaSupport,
   cudaPackages ? { },
 }:
@@ -20,8 +18,7 @@ let
   fastdeploy = callPackage ./fastdeploy-ppocr.nix {
     inherit cudaSupport cudaPackages;
   };
-  sources = lib.importJSON ./pin.json;
-  source = if isBeta then sources.beta else sources.stable;
+  source = lib.importJSON ./pin.json;
   maaUtils = fetchFromGitHub {
     owner = "MaaXYZ";
     repo = "MaaUtils";
@@ -29,7 +26,7 @@ let
   };
 in
 stdenv.mkDerivation (finalAttrs: {
-  pname = "maa-assistant-arknights" + lib.optionalString isBeta "-beta";
+  pname = "maa-assistant-arknights";
   version = source.version;
 
   src = fetchFromGitHub {
@@ -68,28 +65,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   cmakeBuildType = "None";
 
-  doInstallCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
-  nativeInstallCheckInputs = [ python3 ];
-  installCheckPhase = ''
-    runHook preInstallCheck
-    python3 - <<'PYTHON'
-    import ctypes
-    import os
-
-    out = os.environ["out"]
-    core = ctypes.CDLL(f"{out}/lib/libMaaCore${stdenv.hostPlatform.extensions.sharedLibrary}")
-    core.AsstGetVersion.restype = ctypes.c_char_p
-    assert core.AsstGetVersion().decode() == "v${finalAttrs.version}"
-    core.AsstSetUserDir.argtypes = [ctypes.c_char_p]
-    core.AsstSetUserDir.restype = ctypes.c_bool
-    assert core.AsstSetUserDir(os.fsencode(os.environ["TMPDIR"]))
-    core.AsstLoadResource.argtypes = [ctypes.c_char_p]
-    core.AsstLoadResource.restype = ctypes.c_bool
-    assert core.AsstLoadResource(os.fsencode(f"{out}/share/${finalAttrs.pname}"))
-    PYTHON
-    runHook postInstallCheck
-  '';
-
   cmakeFlags = [
     (lib.cmakeBool "BUILD_SHARED_LIBS" true)
     (lib.cmakeBool "INSTALL_FLATTEN" false)
diff --git a/pkgs/by-name/ma/maa-assistant-arknights/pin.json b/pkgs/by-name/ma/maa-assistant-arknights/pin.json
index a1e1e409ab93..547e411b9851 100644
--- a/pkgs/by-name/ma/maa-assistant-arknights/pin.json
+++ b/pkgs/by-name/ma/maa-assistant-arknights/pin.json
@@ -1,18 +1,8 @@
 {
-  "stable": {
-    "version": "6.20.0",
-    "hash": "sha256-zZH4c/tuFyK5UsSKkJxbRalYsnjzfYXPzau0FC6RDKk=",
-    "maaUtils": {
-      "rev": "6e9ba33f6ad835418097d9324c01c44a82825a2b",
-      "hash": "sha256-g6FoqD3EBldHwgULILmxxR9rJajBP5fm6YJynUA8TFY="
-    }
-  },
-  "beta": {
-    "version": "6.20.0",
-    "hash": "sha256-zZH4c/tuFyK5UsSKkJxbRalYsnjzfYXPzau0FC6RDKk=",
-    "maaUtils": {
-      "rev": "6e9ba33f6ad835418097d9324c01c44a82825a2b",
-      "hash": "sha256-g6FoqD3EBldHwgULILmxxR9rJajBP5fm6YJynUA8TFY="
-    }
+  "version": "6.20.0",
+  "hash": "sha256-zZH4c/tuFyK5UsSKkJxbRalYsnjzfYXPzau0FC6RDKk=",
+  "maaUtils": {
+    "rev": "6e9ba33f6ad835418097d9324c01c44a82825a2b",
+    "hash": "sha256-g6FoqD3EBldHwgULILmxxR9rJajBP5fm6YJynUA8TFY="
   }
 }
diff --git a/pkgs/by-name/ma/maa-assistant-arknights/update.sh b/pkgs/by-name/ma/maa-assistant-arknights/update.sh
index fff4fe377f41..037f54db7ade 100755
--- a/pkgs/by-name/ma/maa-assistant-arknights/update.sh
+++ b/pkgs/by-name/ma/maa-assistant-arknights/update.sh
@@ -16,16 +16,7 @@ prefetch_source() {
         '{version: $version, hash: $hash, maaUtils: {rev: $rev, hash: $utilsHash}}'
 }
 
-version_stable=$(curl -fsSL "https://api.github.com/repos/$repo/releases/latest" | jq -er .tag_name)
-version_beta=$(curl -fsSL "https://api.github.com/repos/$repo/releases?per_page=1" | jq -er '.[0].tag_name')
-
-stable=$(prefetch_source "$version_stable")
-if [[ "$version_beta" == "$version_stable" ]]; then
-    beta="$stable"
-else
-    beta=$(prefetch_source "$version_beta")
-fi
-
-jq -n --argjson stable "$stable" --argjson beta "$beta" \
-    '{stable: $stable, beta: $beta}' > "$directory/pin.json"
+version=$(curl -fsSL "https://api.github.com/repos/$repo/releases/latest" | jq -er .tag_name)
+pin=$(prefetch_source "$version")
+printf '%s\n' "$pin" > "$directory/pin.json"
 cat "$directory/pin.json"
