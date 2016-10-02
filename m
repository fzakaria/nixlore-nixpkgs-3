From: "Damien Cassou" <damien@cassou.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] all-the-icons: add font dependencies
Date: Sun, 02 Oct 2016 06:00:36 +0000
Message-ID: <19152.patch.f90dac91094e@nixpkgs.nixlore.dev>
In-Reply-To: <19152@nixpkgs.nixlore.dev>
References: <19152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19152/commits/f90dac91094ec07fcf7e161a0d785a64762f1971
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix   |  3 ++-
 pkgs/top-level/emacs-packages.nix | 19 +++++++++++++++++++
 2 files changed, 21 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 343cc630fe18..f5c57ab02a20 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12972,7 +12972,8 @@ in
     external = {
       inherit (haskellPackages) ghc-mod structured-haskell-mode Agda hindent;
       inherit (pythonPackages) elpy;
-      inherit rtags libffi autoconf automake libpng zlib poppler pkgconfig;
+      inherit rtags libffi autoconf automake libpng zlib poppler pkgconfig
+      inherit font-awesome-ttf;
     };
   };
 
diff --git a/pkgs/top-level/emacs-packages.nix b/pkgs/top-level/emacs-packages.nix
index 3687c450b7b4..2225be2ca209 100644
--- a/pkgs/top-level/emacs-packages.nix
+++ b/pkgs/top-level/emacs-packages.nix
@@ -75,6 +75,25 @@ let
 
   ## START HERE
 
+  all-the-icons = melpaBuild rec {
+    pname = "all-the-icons";
+    version = "2.0.0";
+    src = fetchFromGitHub {
+      owner = "domtronn";
+      repo = "${pname}.el";
+      rev = version;
+      sha256 = "1zw6mkayf9dqxkk6pfb6niarkxk1jcwdln45jp7q7n8vq3cqg6rp";
+    };
+    propagatedBuildInputs = with external; [ font-awesome-ttf atom-file-icons ];
+    fileSpecs = [ "*.el" "data" ];
+    packageRequires = [ dash ];
+    meta = {
+      description = "A utility package to collect various Icon Fonts and propertize them within Emacs";
+      license = mit;
+    };
+  };
+
+
   tablist = melpaBuild rec {
     pname = "tablist";
     inherit (pdf-tools) src version;
