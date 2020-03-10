From: "LightDiscord" <root@arnaud.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bulk_extractor: init at 1.6.0
Date: Tue, 10 Mar 2020 17:52:24 +0000
Message-ID: <82265.patch.b434142b44e1@nixpkgs.nixlore.dev>
In-Reply-To: <82265@nixpkgs.nixlore.dev>
References: <82265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82265/commits/b434142b44e12d82de68bae27dbb68f1ed19b42a
X-GitHub-Login: lightdiscord
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/bulk-extractor/default.nix | 35 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix            |  2 ++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/tools/misc/bulk-extractor/default.nix

diff --git a/pkgs/tools/misc/bulk-extractor/default.nix b/pkgs/tools/misc/bulk-extractor/default.nix
new file mode 100644
index 000000000000..3a1349cadcfd
--- /dev/null
+++ b/pkgs/tools/misc/bulk-extractor/default.nix
@@ -0,0 +1,35 @@
+{ stdenv, fetchFromGitHub, autoreconfHook, flex, openssl, zlib }:
+
+stdenv.mkDerivation rec {
+  pname = "bulk_extractor";
+  version = "1.6.0";
+
+  src = fetchFromGitHub {
+    owner = "simsong";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "0z4zb508gdsblv5jxcnpkwnhll3m6850rdy5v829c0marf9wyc5c";
+    fetchSubmodules = true;
+  };
+
+  configureFlags = ["--disable-BEViewer"];
+
+  enableParallelBuilding = true;
+  nativeBuildInputs = [autoreconfHook];
+  buildInputs = [flex openssl zlib];
+
+  meta = with stdenv.lib; {
+    description = "A program for scanning and extracting useful information";
+    longDescription = ''
+      bulk_extractor is a C++ program that scans a disk image, a file, or a directory of files and extracts useful information without
+      parsing the file system or file system structures. The results are stored in feature files that can be easily inspected, parsed,
+      or processed with automated tools.
+    '';
+    homepage = "https://github.com/simsong/bulk_extractor";
+    downloadPage = "http://downloads.digitalcorpora.org/downloads/bulk_extractor/";
+    changelog = "https://github.com/simsong/bulk_extractor/blob/v${version}/ChangeLog";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ lightdiscord ];
+    platforms = ["x86_64-linux"];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6416a8061190..eb3cc07a1e3f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -26507,6 +26507,8 @@ in
 
   coz = callPackage ../development/tools/analysis/coz {};
 
+  bulk_extractor = callPackage ../tools/misc/bulk-extractor {};
+
   keycard-cli = callPackage ../tools/security/keycard-cli {};
 
   sieveshell = with python3.pkgs; toPythonApplication managesieve;
