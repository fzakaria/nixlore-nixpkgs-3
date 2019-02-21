From: "Jan Malakhovski" <oxij@oxij.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libxml2Python: move from all-packages.nix
Date: Thu, 21 Feb 2019 03:00:27 +0000
Message-ID: <56119.patch.69e607967dc3@nixpkgs.nixlore.dev>
In-Reply-To: <56119@nixpkgs.nixlore.dev>
References: <56119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56119/commits/69e607967dc37908259d5a892090c586d60dde5d
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libxml2/python.nix | 13 +++++++++++++
 pkgs/top-level/all-packages.nix               | 11 +----------
 2 files changed, 14 insertions(+), 10 deletions(-)
 create mode 100644 pkgs/development/libraries/libxml2/python.nix

diff --git a/pkgs/development/libraries/libxml2/python.nix b/pkgs/development/libraries/libxml2/python.nix
new file mode 100644
index 000000000000..b50523cc78a8
--- /dev/null
+++ b/pkgs/development/libraries/libxml2/python.nix
@@ -0,0 +1,13 @@
+# slightly hacky
+{ buildEnv, libxml2 }:
+
+buildEnv {
+  name = "libxml2+py-${libxml2.version}";
+  paths = with libxml2; [ dev bin py ];
+  inherit (libxml2) passthru;
+  # the hook to find catalogs is hidden by buildEnv
+  postBuild = ''
+    mkdir "$out/nix-support"
+    cp '${libxml2.dev}/nix-support/propagated-build-inputs' "$out/nix-support/"
+  '';
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1bbbbdcea03e..c46fa13e22f9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11505,16 +11505,7 @@ in
 
   libxml2 = callPackage ../development/libraries/libxml2 { };
 
-  libxml2Python = pkgs.buildEnv { # slightly hacky
-    name = "libxml2+py-${res.libxml2.version}";
-    paths = with libxml2; [ dev bin py ];
-    inherit (libxml2) passthru;
-    # the hook to find catalogs is hidden by buildEnv
-    postBuild = ''
-      mkdir "$out/nix-support"
-      cp '${libxml2.dev}/nix-support/propagated-build-inputs' "$out/nix-support/"
-    '';
-  };
+  libxml2Python = callPackage ../development/libraries/libxml2/python.nix { };
 
   libxmlb = callPackage ../development/libraries/libxmlb { };
 
