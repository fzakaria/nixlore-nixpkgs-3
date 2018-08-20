From: "Andrey Komarov" <taukus@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tdlib: init at 2018-03-20
Date: Mon, 20 Aug 2018 00:20:46 +0000
Message-ID: <45359.patch.464f7b5e79e0@nixpkgs.nixlore.dev>
In-Reply-To: <45359@nixpkgs.nixlore.dev>
References: <45359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45359/commits/464f7b5e79e0de79ac312eea71a099b62db9003f
X-GitHub-Login: andrey-komarov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/tdlib/default.nix | 24 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  2 ++
 2 files changed, 26 insertions(+)
 create mode 100644 pkgs/development/libraries/tdlib/default.nix

diff --git a/pkgs/development/libraries/tdlib/default.nix b/pkgs/development/libraries/tdlib/default.nix
new file mode 100644
index 000000000000..8184cadc90fd
--- /dev/null
+++ b/pkgs/development/libraries/tdlib/default.nix
@@ -0,0 +1,24 @@
+{ stdenv, fetchFromGitHub, cmake, gperf, openssl, readline, zlib }:
+
+stdenv.mkDerivation rec {
+  version = "2018-03-20";
+  name = "tdlib-${version}";
+
+  src = fetchFromGitHub {
+    owner = "tdlib";
+    repo = "td";
+    rev = "cfe4d9bdcee9305632eb228a46a95407d05b5c7a";
+    sha256 = "0445hiqp2gmkd60kcv7r10li7k09bjrzy3ywd43iwc99jay1pwc1";
+  };
+
+  buildInputs = [ gperf openssl readline zlib ];
+  nativeBuildInputs = [ cmake ];
+
+  meta = with stdenv.lib; {
+    description = "Cross-platform library for building Telegram clients";
+    homepage = "https://core.telegram.org/tdlib/";
+    license = [ licenses.boost ];
+    platforms = platforms.linux;
+  };
+}
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d65691ba2b7a..01a8b5a2ff44 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12093,6 +12093,8 @@ with pkgs;
 
   tclx = callPackage ../development/libraries/tclx { };
 
+  tdlib = callPackage ../development/libraries/tdlib { };
+
   ntdb = callPackage ../development/libraries/ntdb {
     python = python2;
   };
