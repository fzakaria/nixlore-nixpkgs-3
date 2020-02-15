From: "Brett L" <btlvr@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] dumpasn1: init at unstable-2014-06-26
Date: Sat, 15 Feb 2020 20:39:48 +0000
Message-ID: <80201.patch.398551b74947@nixpkgs.nixlore.dev>
In-Reply-To: <80201@nixpkgs.nixlore.dev>
References: <80201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80201/commits/398551b74947506cc04234d9b56cf7f6e11b74a4
X-GitHub-Login: btlvr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/dumpasn1/default.nix | 30 ++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix          |  2 ++
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/tools/security/dumpasn1/default.nix

diff --git a/pkgs/tools/security/dumpasn1/default.nix b/pkgs/tools/security/dumpasn1/default.nix
new file mode 100644
index 000000000000..7c9d0a4fc65d
--- /dev/null
+++ b/pkgs/tools/security/dumpasn1/default.nix
@@ -0,0 +1,30 @@
+{ stdenv, fetchFromGitHub }:
+
+stdenv.mkDerivation rec {
+  pname = "dumpasn1";
+  version = "unstable-2014-06-26";
+
+  hardeningDisable = [ "all" ];
+
+  src = fetchFromGitHub {
+    owner = "clibs";
+    repo = "dumpasn1";
+    rev = "a73ca41a1ec1a44e655e98b627e24f91d8ae2477";
+    sha256 = "06bc3qhf137aj5dd1vjxgnfpd41mg00c9qvgfd5dijzrgfl66fa1";
+  };
+
+  buildPhase = "gcc ./dumpasn1.c";
+
+  installPhase = ''
+    mkdir -p $out/bin
+    cp ./a.out $out/bin/dumpasn1
+  '';
+
+  meta = with stdenv.lib; {
+    description =
+      "object dump program that will dump data encoded using any of the ASN.1 encoding rules in a variety of user-specified formats";
+    homepage = "https://www.cs.auckland.ac.nz/~pgut001/";
+    maintainers = with maintainers; [ btlvr ];
+    license = licenses.bsdOriginal;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 383c9b1d30ce..c3891b6e5bd0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2901,6 +2901,8 @@ in
 
   duff = callPackage ../tools/filesystems/duff { };
 
+  dumpasn1 = callPackage ../tools/security/dumpasn1 { };
+
   dumptorrent = callPackage ../tools/misc/dumptorrent { };
 
   duo-unix = callPackage ../tools/security/duo-unix { };
