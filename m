From: "Max Gonzih" <gonzih@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gorun: init at 2018-04-08
Date: Sat, 27 Apr 2019 02:09:01 +0000
Message-ID: <60300.patch.66cfeaa87a8c@nixpkgs.nixlore.dev>
In-Reply-To: <60300@nixpkgs.nixlore.dev>
References: <60300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60300/commits/66cfeaa87a8c82d5adaceb1ad51cbab2b3157884
X-GitHub-Login: Gonzih
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

be
---
 pkgs/development/tools/gorun/default.nix | 22 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix          |  2 ++
 2 files changed, 24 insertions(+)
 create mode 100644 pkgs/development/tools/gorun/default.nix

diff --git a/pkgs/development/tools/gorun/default.nix b/pkgs/development/tools/gorun/default.nix
new file mode 100644
index 000000000000..6069561d87ed
--- /dev/null
+++ b/pkgs/development/tools/gorun/default.nix
@@ -0,0 +1,22 @@
+{ stdenv, buildGoPackage, fetchFromGitHub }:
+
+buildGoPackage rec {
+  pname = "gorun";
+  version = "2018-04-08";
+  goPackagePath = "github.com/erning/gorun";
+
+  src = fetchFromGitHub {
+    owner = "erning";
+    repo = "gorun";
+    rev = "85cd5f5e084af0863ed0c3f18c00e64526d1b899";
+    sha256 = "1hdqimfzpynnpqc7p8m8hkcv9dlfbd8kl22979i6626nq57dvln8";
+  };
+
+  meta = with stdenv.lib; {
+    description = "Tool enabling one to put a \"bang line\" in the source code of a Go program to run it, or to run such a source code file explicitly.";
+    homepage = https://github.com/erning/gorun;
+    license = licenses.gpl3;
+    maintainers = with maintainers; [ Gonzih ];
+    platforms = platforms.linux ++ platforms.darwin;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0eff51bc736c..6ee4de7c1e8b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -21768,6 +21768,8 @@ in
 
   gogui = callPackage ../games/gogui {};
 
+  gorun = callPackage ../development/tools/gorun {};
+
   gscrabble = python3Packages.callPackage ../games/gscrabble {};
 
   gshogi = python3Packages.callPackage ../games/gshogi {};
