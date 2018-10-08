From: =?utf-8?q?Edward_Tj=C3=B6rnhammar?= <ed@cflags.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] googletest: init at 1.8.1
Date: Mon, 08 Oct 2018 10:17:26 +0000
Message-ID: <48040.patch.7c3ec87c3412@nixpkgs.nixlore.dev>
In-Reply-To: <48040@nixpkgs.nixlore.dev>
References: <48040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48040/commits/7c3ec87c34120301a44d7adfe28c3c3be2cd066e
X-GitHub-Login: edwtjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Luke Adams <luke.adams@belljar.io>
Co-authored-by: Volth <volth@webmaster.ms>
Co-authored-by: Jörg Thalheim <Mic92@users.noreply.github.com>
---
 .../libraries/googletest/default.nix          | 30 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 +++
 2 files changed, 34 insertions(+)
 create mode 100644 pkgs/development/libraries/googletest/default.nix

diff --git a/pkgs/development/libraries/googletest/default.nix b/pkgs/development/libraries/googletest/default.nix
new file mode 100644
index 000000000000..e993d35ca892
--- /dev/null
+++ b/pkgs/development/libraries/googletest/default.nix
@@ -0,0 +1,30 @@
+{ stdenv, lib, fetchFromGitHub, cmake }:
+
+stdenv.mkDerivation rec {
+  pname = "googletest";
+  version = "1.8.1";
+  name = pname + "-" + version;
+
+  src = fetchFromGitHub {
+    owner = "google";
+    repo = pname;
+    rev = "release-" + version;
+    sha256 = "0270msj6n7mggh4xqqjp54kswbl7mkcc8px1p5dqdpmw5ngh9fzk";
+  };
+
+  buildInputs = [ cmake ];
+
+  postInstall = ''
+    mkdir -p $out/share/${name}
+    for f in $(ls -I build ..);do
+      mv ../$f $out/share/${name}
+    done
+  '';
+
+  meta = with stdenv.lib; {
+    homepage = https://github.com/google/googletest;
+    description = "C++ testing and mocking framework.";
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ edwtjo ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0d87315556aa..9a56aaebf779 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16730,6 +16730,8 @@ with pkgs;
     python = python3;
   };
 
+  googletest = callPackage ../development/libraries/googletest { };
+
   gopher = callPackage ../applications/networking/gopher/gopher { };
 
   gopherclient = libsForQt5.callPackage ../applications/networking/gopher/gopherclient { };
@@ -18530,6 +18532,8 @@ with pkgs;
     python = python3;
   };
 
+  properties-cpp = callPackage ../development/libraries/properties-cpp { };
+
   protonmail-bridge = libsForQt5.callPackage ../applications/networking/protonmail-bridge { };
 
   psi = callPackage ../applications/networking/instant-messengers/psi { };
