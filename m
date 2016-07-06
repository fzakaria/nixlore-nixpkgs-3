From: "Nathan Moore" <nathanmoore@cox.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] zelda_roth_se: init at 1.0.8
Date: Wed, 06 Jul 2016 18:30:41 +0000
Message-ID: <16760.patch.9175ef916c21@nixpkgs.nixlore.dev>
In-Reply-To: <16760@nixpkgs.nixlore.dev>
References: <16760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16760/commits/9175ef916c21b02ef03f664d8f3c451ae116d830
X-GitHub-Login: ekureina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/zelda_roth_se/default.nix | 28 ++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix      |  2 ++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/games/zelda_roth_se/default.nix

diff --git a/pkgs/games/zelda_roth_se/default.nix b/pkgs/games/zelda_roth_se/default.nix
new file mode 100644
index 000000000000..1889d86d1c1b
--- /dev/null
+++ b/pkgs/games/zelda_roth_se/default.nix
@@ -0,0 +1,28 @@
+{ stdenv, fetchgit, cmake, zip }:
+
+stdenv.mkDerivation rec {
+  name = "zelda_roth_se-${version}";
+  version = "1.0.8";
+  
+  src = fetchgit {
+    url = "https://github.com/christopho/zelda_roth_se.git";
+    rev = "90060af19bb84e391571f31a1f394aa04cc812c3";
+    sha256 = "0217mrw995ccim80bl6yaypbsanhvdns4z1qkxfpfxj7ipf7bjk7";
+  };
+  
+  buildInputs = [ cmake zip ];
+
+  meta = with stdenv.lib; {
+    description = "A solarus quest";
+    longDescription = ''
+      The Legend of Zelda: Return of the Hylian Solarus Edition
+      is a Solarus remake of Vincent Jouillat's fan game of similar
+      name. It is written in lua.
+    '';
+    homepage = http://www.solarus-games.org;
+    license = licenses.gpl3;
+    maintainers = [ maintainers.Nate-Devv ];
+    platforms = platforms.all;
+  };
+  
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5155a0d70e09..0d49a6cc4552 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15768,6 +15768,8 @@ in
   zandronum-bin = hiPrio (callPackage ../games/zandronum/bin.nix { });
 
   zangband = callPackage ../games/zangband { };
+  
+  zelda_roth_se = callPackage ../games/zelda_roth_se { };
 
   zdoom = callPackage ../games/zdoom { };
 
