From: "Nathan Moore" <nathanmoore@cox.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] zsdx: init at 1.10.3
Date: Wed, 06 Jul 2016 18:30:40 +0000
Message-ID: <16760.patch.c173bff04a3d@nixpkgs.nixlore.dev>
In-Reply-To: <16760@nixpkgs.nixlore.dev>
References: <16760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16760/commits/c173bff04a3dfcef6be70ff565a06d1b4fa9620a
X-GitHub-Login: ekureina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/zsdx/default.nix     | 27 +++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix |  2 ++
 2 files changed, 29 insertions(+)
 create mode 100644 pkgs/games/zsdx/default.nix

diff --git a/pkgs/games/zsdx/default.nix b/pkgs/games/zsdx/default.nix
new file mode 100644
index 000000000000..78d896926796
--- /dev/null
+++ b/pkgs/games/zsdx/default.nix
@@ -0,0 +1,27 @@
+{ stdenv, fetchgit, cmake, zip }:
+
+stdenv.mkDerivation rec {
+  name = "zsdx-${version}";
+  version = "1.10.3";
+  
+  src = fetchgit {
+    url = "https://github.com/christopho/zsdx.git";
+    rev = "cb4b1b50b03d9e9a0a852e8528e4450ca72ed8f8";
+    sha256 = "18x5cbl27b294ilmdmvijy19da6vl0m32kxwdx51hc67vzzgnwxd";
+  };
+  
+  buildInputs = [ cmake zip ];
+
+  meta = with stdenv.lib; {
+    description = "A solarus quest";
+    longDescription = ''
+      The Legend of Zelda: Mystery of Solarus DX is the
+      first game made with Solarus.  It is written in lua.
+    '';
+    homepage = http://www.solarus-games.org;
+    license = licenses.gpl3;
+    maintainers = [ maintainers.Nate-Devv ];
+    platforms = platforms.all;
+  };
+  
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c153271422f7..5155a0d70e09 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15778,6 +15778,8 @@ in
   keen4 = callPackage ../games/keen4 { };
 
   zeroad = callPackage ../games/0ad { };
+  
+  zsdx = callPackage ../games/zsdx { };
 
   ### DESKTOP ENVIRONMENTS
 
