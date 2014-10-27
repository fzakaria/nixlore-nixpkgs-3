From: "Moritz Ulrich" <moritz@tarn-vedra.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/14] rename patches -> overrides
Date: Mon, 27 Oct 2014 11:52:48 +0000
Message-ID: <4682.patch.6157cc0c293d@nixpkgs.nixlore.dev>
In-Reply-To: <4682@nixpkgs.nixlore.dev>
References: <4682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4682/commits/6157cc0c293d5e03bf4c8423cbda9b6f9bd081dc
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/chicken/eggDerivation.nix |  8 ++++----
 pkgs/development/compilers/chicken/overrides.nix     | 10 ++++++++++
 pkgs/development/compilers/chicken/patches.nix       | 10 ----------
 3 files changed, 14 insertions(+), 14 deletions(-)
 create mode 100644 pkgs/development/compilers/chicken/overrides.nix
 delete mode 100644 pkgs/development/compilers/chicken/patches.nix

diff --git a/pkgs/development/compilers/chicken/eggDerivation.nix b/pkgs/development/compilers/chicken/eggDerivation.nix
index 9a7c56da11a0..b3c96171478d 100644
--- a/pkgs/development/compilers/chicken/eggDerivation.nix
+++ b/pkgs/development/compilers/chicken/eggDerivation.nix
@@ -7,12 +7,12 @@
 
 let
   libPath = "${chicken}/var/lib/chicken/${toString chicken.binaryVersion}/";
-  patches = import ./patches.nix;
+  overrides = import ./overrides.nix;
   lib = stdenv.lib;
   baseName = (builtins.parseDrvName name).name;
-  patch = if builtins.hasAttr baseName patches
+  override = if builtins.hasAttr baseName overrides
    then
-     builtins.getAttr baseName patches
+     builtins.getAttr baseName overrides
    else
      {};
 in
@@ -45,4 +45,4 @@ stdenv.mkDerivation ({
         --prefix PATH : "$out/bin:$CHICKEN_REPOSITORY_EXTRA:$CHICKEN_REPOSITORY"
     done
   '';
-} // (builtins.removeAttrs args ["name" "buildInputs"]) // patch)
+} // (builtins.removeAttrs args ["name" "buildInputs"]) // override)
diff --git a/pkgs/development/compilers/chicken/overrides.nix b/pkgs/development/compilers/chicken/overrides.nix
new file mode 100644
index 000000000000..9fdda9b6d9fe
--- /dev/null
+++ b/pkgs/development/compilers/chicken/overrides.nix
@@ -0,0 +1,10 @@
+{
+  setup-helper = {
+    preBuild = ''
+      substituteInPlace setup-helper.setup \
+        --replace "(chicken-home)" \"$out/share/\"
+
+        cat setup-helper.setup
+    '';
+  };
+}
diff --git a/pkgs/development/compilers/chicken/patches.nix b/pkgs/development/compilers/chicken/patches.nix
deleted file mode 100644
index 9fdda9b6d9fe..000000000000
--- a/pkgs/development/compilers/chicken/patches.nix
+++ /dev/null
@@ -1,10 +0,0 @@
-{
-  setup-helper = {
-    preBuild = ''
-      substituteInPlace setup-helper.setup \
-        --replace "(chicken-home)" \"$out/share/\"
-
-        cat setup-helper.setup
-    '';
-  };
-}
