From: "TheSola10" <thesola10@bobile.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] criterion: init at verison 2.3.3
Date: Mon, 07 Oct 2019 11:13:36 +0000
Message-ID: <70609.patch.d166cdd0a163@nixpkgs.nixlore.dev>
In-Reply-To: <70609@nixpkgs.nixlore.dev>
References: <70609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70609/commits/d166cdd0a16322abe5e6c5135a4ff56e4523a579
X-GitHub-Login: Thesola10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/criterion/default.nix           | 41 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/development/libraries/criterion/default.nix

diff --git a/pkgs/development/libraries/criterion/default.nix b/pkgs/development/libraries/criterion/default.nix
new file mode 100644
index 000000000000..3e8365552fd9
--- /dev/null
+++ b/pkgs/development/libraries/criterion/default.nix
@@ -0,0 +1,41 @@
+{ stdenv, fetchFromGitHub, cmake, pkg-config, boxfort, libcsptr, dyncall, nanomsg }:
+
+stdenv.mkDerivation rec {
+  pname = "criterion";
+  version = "2.3.3";
+
+  src = fetchFromGitHub
+    { owner = "Snaipe";
+      repo = "Criterion";
+      rev = "v${version}";
+      fetchSubmodules = true;
+      sha256 = "0y1ay8is54k3y82vagdy0jsa3nfkczpvnqfcjm5n9iarayaxaq8p";
+    };
+
+  buildInputs =
+    [ boxfort
+      libcsptr
+      dyncall
+      nanomsg
+    ];
+
+  nativeBuildInputs =
+    [ cmake
+      pkg-config
+    ];
+
+  # CMake needs a little help to find BoxFort and pkg-config
+  preConfigure = ''
+    mkdir -p .third-party
+    ln -s ${boxfort} .third-party/boxfort
+    ln -s ${pkg-config} .third-party/pkg-config
+  '';
+
+  meta = with stdenv.lib;
+    { description = "A cross-platform C and C++ unit testing framework for the 21st century.";
+      homepage    = "https://criterion.readthedocs.io";
+      license     = licenses.mit;
+      platforms   = platforms.all;
+      maintainers = with maintainers; [ thesola10 ];
+    };
+  }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7da14d4da980..0eb9fff34b8b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -799,6 +799,8 @@ in
 
   boxfort = callPackage ../development/libraries/boxfort { };
 
+  criterion = callPackage ../development/libraries/criterion { };
+
   crc32c = callPackage ../development/libraries/crc32c { };
 
   cue = callPackage ../development/tools/cue { };
