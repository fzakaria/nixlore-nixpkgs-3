From: "Moritz Ulrich" <moritz@tarn-vedra.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/14] Implement patches.nix to override parts of a derivation
Date: Mon, 27 Oct 2014 11:52:47 +0000
Message-ID: <4682.patch.172e55c7fcbf@nixpkgs.nixlore.dev>
In-Reply-To: <4682@nixpkgs.nixlore.dev>
References: <4682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4682/commits/172e55c7fcbf3de9fa6799ce520dc5b7b0a08ede
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/chicken/eggDerivation.nix | 10 +++++++++-
 pkgs/development/compilers/chicken/patches.nix       | 10 ++++++++++
 2 files changed, 19 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/compilers/chicken/patches.nix

diff --git a/pkgs/development/compilers/chicken/eggDerivation.nix b/pkgs/development/compilers/chicken/eggDerivation.nix
index f9a3da83eaba..9a7c56da11a0 100644
--- a/pkgs/development/compilers/chicken/eggDerivation.nix
+++ b/pkgs/development/compilers/chicken/eggDerivation.nix
@@ -7,6 +7,14 @@
 
 let
   libPath = "${chicken}/var/lib/chicken/${toString chicken.binaryVersion}/";
+  patches = import ./patches.nix;
+  lib = stdenv.lib;
+  baseName = (builtins.parseDrvName name).name;
+  patch = if builtins.hasAttr baseName patches
+   then
+     builtins.getAttr baseName patches
+   else
+     {};
 in
 stdenv.mkDerivation ({
   name = "chicken-${name}";
@@ -37,4 +45,4 @@ stdenv.mkDerivation ({
         --prefix PATH : "$out/bin:$CHICKEN_REPOSITORY_EXTRA:$CHICKEN_REPOSITORY"
     done
   '';
-} // (builtins.removeAttrs args ["name" "buildInputs"]))
+} // (builtins.removeAttrs args ["name" "buildInputs"]) // patch)
diff --git a/pkgs/development/compilers/chicken/patches.nix b/pkgs/development/compilers/chicken/patches.nix
new file mode 100644
index 000000000000..9fdda9b6d9fe
--- /dev/null
+++ b/pkgs/development/compilers/chicken/patches.nix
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
