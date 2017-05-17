From: "lufia" <lufia@lufia.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] google-app-engine-go-sdk: init at 1.9.53
Date: Wed, 17 May 2017 12:12:17 +0000
Message-ID: <25856.patch.600de23deaa5@nixpkgs.nixlore.dev>
In-Reply-To: <25856@nixpkgs.nixlore.dev>
References: <25856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25856/commits/600de23deaa5a10351359296a471281ed26d25ec
X-GitHub-Login: lufia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../google-app-engine-go-sdk/default.nix      | 48 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 50 insertions(+)
 create mode 100644 pkgs/development/tools/google-app-engine-go-sdk/default.nix

diff --git a/pkgs/development/tools/google-app-engine-go-sdk/default.nix b/pkgs/development/tools/google-app-engine-go-sdk/default.nix
new file mode 100644
index 000000000000..3ffeea8f370c
--- /dev/null
+++ b/pkgs/development/tools/google-app-engine-go-sdk/default.nix
@@ -0,0 +1,48 @@
+{ stdenv, fetchurl, unzip, python27, python27Packages, makeWrapper }:
+
+with python27Packages;
+
+assert stdenv.system == "x86_64-linux" || stdenv.system == "x86_64-darwin";
+
+stdenv.mkDerivation rec {
+  name = "google-app-engine-go-sdk-${version}";
+  version = "1.9.53";
+  src =
+    if stdenv.system == "x86_64-linux" then
+      fetchurl {
+        url = "https://storage.googleapis.com/appengine-sdks/featured/go_appengine_sdk_linux_amd64-${version}.zip";
+        sha1 = "9152e132bfe00ecc7605ca8b4c233f8656ada8a6";
+      }
+    else
+      fetchurl {
+        url = "https://storage.googleapis.com/appengine-sdks/featured/go_appengine_sdk_darwin_amd64-${version}.zip";
+        sha1 = "9f352b81a3f4eb97937c45431a7a955f3ba77fc2";
+      };
+
+  buildInputs = [python27 unzip makeWrapper];
+
+  phases = [ "installPhase" "fixupPhase" ];
+
+  installPhase = ''
+    mkdir -p "$out"
+    unzip -d "$out" "$src"
+
+    # create wrappers with correct env
+    for i in goapp appcfg.py
+	do
+        prog="$out/go_appengine/$i"
+        wrapper="$out/bin/$i"
+        makeWrapper "$prog" "$wrapper" \
+            --prefix PATH : "${python27}/bin" \
+            --prefix PYTHONPATH : "$(toPythonPath ${cffi}):$(toPythonPath ${cryptography}):$(toPythonPath ${pyopenssl})"
+    done
+  '';
+
+  meta = with stdenv.lib; {
+    description = "Google App Engine SDK for Go";
+    version = version;
+    homepage = "https://cloud.google.com/appengine/docs/go/";
+    license = licenses.asl20;
+    platforms = with platforms; linux ++ darwin;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3fac1be85085..07de2fe2cbb1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2098,6 +2098,8 @@ with pkgs;
   # rename to upower-notify?
   go-upower-notify = callPackage ../tools/misc/upower-notify { };
 
+  google-app-engine-go-sdk = callPackage ../development/tools/google-app-engine-go-sdk { };
+
   google-authenticator = callPackage ../os-specific/linux/google-authenticator { };
 
   google-cloud-sdk = callPackage ../tools/admin/google-cloud-sdk { };
