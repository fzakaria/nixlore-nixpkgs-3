From: "Jean-Alexandre Peyroux" <m@j4.pe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] Add The Little Brother's Database (lbdb) package
Date: Tue, 27 Aug 2013 07:36:22 +0000
Message-ID: <869.patch.d0f40f17b8a5@nixpkgs.nixlore.dev>
In-Reply-To: <869@nixpkgs.nixlore.dev>
References: <869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/869/commits/d0f40f17b8a531f9aad8c44ec601284b6a9c2986
X-GitHub-Login: apeyroux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/lbdb/default.nix | 20 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix  |  1 +
 2 files changed, 21 insertions(+)
 create mode 100644 pkgs/tools/misc/lbdb/default.nix

diff --git a/pkgs/tools/misc/lbdb/default.nix b/pkgs/tools/misc/lbdb/default.nix
new file mode 100644
index 000000000000..8775a7dc8373
--- /dev/null
+++ b/pkgs/tools/misc/lbdb/default.nix
@@ -0,0 +1,20 @@
+{ stdenv, fetchurl, perl, finger_bsd }:
+
+let
+	version = "0.38";
+in
+
+stdenv.mkDerivation {
+	name = "lbdb-${version}";
+	src = fetchurl {
+		url = "http://www.spinnaker.de/debian/lbdb_${version}.tar.gz";
+		md5 = "a8e65f1400c90818ff324dc4fd67eba2";
+	};
+
+  	buildInputs = [ perl finger_bsd ];
+
+	meta = {
+	    homepage = "http://www.spinnaker.de/lbdb/";
+	    description = "The Little Brother's Database (lbdb)";
+	};
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9c4d481d47b4..dca9685e49bd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8114,6 +8114,7 @@ let
   };
 
   mutt = callPackage ../applications/networking/mailreaders/mutt { };
+  lbdb = callPackage ../tools/misc/lbdb { };
 
   ruby_gpgme = callPackage ../development/libraries/ruby_gpgme {
     ruby = ruby19;
