From: "Kirill Pimenov" <kirushik@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tcplay: init at 2.0
Date: Fri, 24 Jun 2016 09:39:30 +0000
Message-ID: <16471.patch.7f263e3d59f2@nixpkgs.nixlore.dev>
In-Reply-To: <16471@nixpkgs.nixlore.dev>
References: <16471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16471/commits/7f263e3d59f2d7bababad9305b6e319b44d224e2
X-GitHub-Login: kirushik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/tcplay/default.nix | 27 ++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix        |  2 ++
 2 files changed, 29 insertions(+)
 create mode 100644 pkgs/tools/security/tcplay/default.nix

diff --git a/pkgs/tools/security/tcplay/default.nix b/pkgs/tools/security/tcplay/default.nix
new file mode 100644
index 000000000000..81b1a68520df
--- /dev/null
+++ b/pkgs/tools/security/tcplay/default.nix
@@ -0,0 +1,27 @@
+{ stdenv, fetchFromGithub, cmake, pkgconfig, libgcrypt, libuuid, devicemapper, libudev, openssl, libgpgerror }:
+
+stdenv.mkDerivation rec {
+  name = "tcplay-2.0";
+
+  src = fetchFromGithub {
+    owner = "bwalex";
+    repo = "tc-play";
+    rev = "v2.0";
+    sha256 = "0bg46ijjdzrfy5yv090sh6rf5wyrpdias2xiciip8qp86w7qj5qf";
+  };
+
+  buildInputs = [ cmake pkgconfig libgcrypt libuuid devicemapper libudev openssl libgpgerror ];
+
+  configurePhase = ''
+    mkdir objdir
+    cd objdir
+    cmake -DCMAKE_INSTALL_PREFIX=$out ..
+  '';
+
+  NIX_CFLAGS_COMPILE = "-fPIC";
+
+  meta = {
+    description = "Free and simple TrueCrypt Implementation based on dm-crypt";
+    license = stdenv.lib.licenses.bsd2;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ecbcdb62681f..6b3e293275d3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3507,6 +3507,8 @@ in
 
   tcpflow = callPackage ../tools/networking/tcpflow { };
 
+  tcplay = callPackage ../tools/security/tcplay { };
+
   teamviewer = callPackage ../applications/networking/remote/teamviewer {
     stdenv = stdenv_32bit;
   };
