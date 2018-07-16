From: "davidak" <git@davidak.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] circleci: init at 0.0.4705-deba4df
Date: Mon, 16 Jul 2018 10:52:08 +0000
Message-ID: <43608.patch.c9dbefca5935@nixpkgs.nixlore.dev>
In-Reply-To: <43608@nixpkgs.nixlore.dev>
References: <43608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43608/commits/c9dbefca59351ab8ece70975202caa3a08539afa
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/circleci/default.nix | 28 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  2 ++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/applications/misc/circleci/default.nix

diff --git a/pkgs/applications/misc/circleci/default.nix b/pkgs/applications/misc/circleci/default.nix
new file mode 100644
index 000000000000..738c1a1fa1fd
--- /dev/null
+++ b/pkgs/applications/misc/circleci/default.nix
@@ -0,0 +1,28 @@
+{ stdenv, fetchurl, bash }:
+
+stdenv.mkDerivation rec {
+  name = "circleci-${version}";
+  version = "0.0.4705-deba4df";
+
+  src = fetchurl {
+    url = "https://github.com/circleci/local-cli/archive/v${version}.tar.gz";
+    sha256 = "0an0d4n87zv379lbapk4aa5x83nmfwgqf1w5vgvnlkmza49xij2q";
+  };
+
+  buildInputs = [ bash ];
+
+  phases = ["unpackPhase" "installPhase"];
+
+  installPhase = ''
+    mkdir -p $out/bin
+    cp circleci.sh $out/bin/circleci
+  '';
+
+  meta = with stdenv.lib; {
+    homepage = https://circleci.com/docs/2.0/local-cli/;
+    description = "Reproduce the CircleCI environment locally and validate config";
+    license = licenses.mit;
+    maintainers = with maintainers; [ davidak ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e0e4bfd40435..9e43e4e36c98 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15518,6 +15518,8 @@ with pkgs;
     cmake = cmake_2_8;
   };
 
+  circleci = callPackage ../applications/misc/circleci { };
+
   codeblocks = callPackage ../applications/editors/codeblocks { };
   codeblocksFull = codeblocks.override { contribPlugins = true; };
 
