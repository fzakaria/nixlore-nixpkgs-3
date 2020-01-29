From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ecdsatool: add to all-packages.nix
Date: Wed, 29 Jan 2020 00:44:53 +0000
Message-ID: <78740.patch.ded3116b3b93@nixpkgs.nixlore.dev>
In-Reply-To: <78740@nixpkgs.nixlore.dev>
References: <78740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78740/commits/ded3116b3b933faea4958d4ce5efbddb86e47b81
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/default.nix           | 28 -----------------------
 pkgs/tools/security/ecdsatool/default.nix | 28 +++++++++++++++++++++++
 pkgs/top-level/all-packages.nix           |  2 ++
 3 files changed, 30 insertions(+), 28 deletions(-)
 delete mode 100644 pkgs/tools/security/default.nix
 create mode 100644 pkgs/tools/security/ecdsatool/default.nix

diff --git a/pkgs/tools/security/default.nix b/pkgs/tools/security/default.nix
deleted file mode 100644
index 0e57a5bab884..000000000000
--- a/pkgs/tools/security/default.nix
+++ /dev/null
@@ -1,28 +0,0 @@
-{ stdenv, pkgs }:
-
-stdenv.mkDerivation {
-  version = "0.0.1";
-  pname = "ecdsatool";
-
-  src = pkgs.fetchFromGitHub {
-    owner = "kaniini";
-    repo = "ecdsatool";
-    rev = "7c0b2c51e2e64d1986ab1dc2c57c2d895cc00ed1";
-    sha256 = "08z9309znkhrjpwqd4ygvm7cd1ha1qbrnlzw64fr8704jrmx762k";
-  };
-
-  configurePhase = ''
-    ./autogen.sh
-    ./configure --prefix=$out
-  '';
-
-  nativeBuildInputs = with pkgs; [openssl autoconf automake];
-  buildInputs = with pkgs; [libuecc];
-
-  meta = with stdenv.lib; {
-    description = "Create and manipulate ECC NISTP256 keypairs.";
-    homepage = https://github.com/kaniini/ecdsatool/;
-    license = with licenses; [free];
-    platforms = platforms.unix;
-  };
-}
diff --git a/pkgs/tools/security/ecdsatool/default.nix b/pkgs/tools/security/ecdsatool/default.nix
new file mode 100644
index 000000000000..0e57a5bab884
--- /dev/null
+++ b/pkgs/tools/security/ecdsatool/default.nix
@@ -0,0 +1,28 @@
+{ stdenv, pkgs }:
+
+stdenv.mkDerivation {
+  version = "0.0.1";
+  pname = "ecdsatool";
+
+  src = pkgs.fetchFromGitHub {
+    owner = "kaniini";
+    repo = "ecdsatool";
+    rev = "7c0b2c51e2e64d1986ab1dc2c57c2d895cc00ed1";
+    sha256 = "08z9309znkhrjpwqd4ygvm7cd1ha1qbrnlzw64fr8704jrmx762k";
+  };
+
+  configurePhase = ''
+    ./autogen.sh
+    ./configure --prefix=$out
+  '';
+
+  nativeBuildInputs = with pkgs; [openssl autoconf automake];
+  buildInputs = with pkgs; [libuecc];
+
+  meta = with stdenv.lib; {
+    description = "Create and manipulate ECC NISTP256 keypairs.";
+    homepage = https://github.com/kaniini/ecdsatool/;
+    license = with licenses; [free];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 94a0019b09e8..8dc039a06b93 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -24770,6 +24770,8 @@ in
 
   dumb = callPackage ../misc/dumb { };
 
+  ecdsatool = callPackage ../tools/security/ecdsatool { };
+
   emulationstation = callPackage ../misc/emulators/emulationstation { };
 
   electricsheep = callPackage ../misc/screensavers/electricsheep { };
