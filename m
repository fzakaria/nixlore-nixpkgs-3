From: "William A. Kennington III" <william@wkennington.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] substitute: Add new package for eventual stdenv inclusion
Date: Wed, 19 Mar 2014 00:03:32 +0000
Message-ID: <1982.patch.b80c325f4a00@nixpkgs.nixlore.dev>
In-Reply-To: <1982@nixpkgs.nixlore.dev>
References: <1982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1982/commits/b80c325f4a004e533a8ce0ed268df3ca37501a72
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/text/substitute/default.nix | 21 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix        |  2 ++
 2 files changed, 23 insertions(+)
 create mode 100644 pkgs/tools/text/substitute/default.nix

diff --git a/pkgs/tools/text/substitute/default.nix b/pkgs/tools/text/substitute/default.nix
new file mode 100644
index 000000000000..9066d277e7e4
--- /dev/null
+++ b/pkgs/tools/text/substitute/default.nix
@@ -0,0 +1,21 @@
+{ stdenv, fetchurl, pkgconfig, autoreconfHook, check }:
+
+stdenv.mkDerivation rec {
+  name = "substitute-0.1.0";
+  
+  src = fetchurl {
+    url = "http://github.com/wkennington/substitute/archive/v0.1.0.tar.gz";
+    sha256 = "0m4hyz39sp1y8fa8v8zmqwyl347ml5qffcivk7c6qchvb9vs1man";
+  };
+
+  buildInputs = [ pkgconfig autoreconfHook check ];
+
+  doCheck = true;
+
+  meta = with stdenv.lib; {
+    description = "A simple utility for replacing strings within a file.";
+    homepage = "https://github.com/wkennington/substitute";
+    license = licenses.mit;
+    platform = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 988c3739f777..5ffed25939a9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9031,6 +9031,8 @@ let
     conf = config.st.conf or null;
   };
 
+  substitute = callPackage ../tools/text/substitute { };
+
   sxiv = callPackage ../applications/graphics/sxiv { };
 
   bittorrentSync = callPackage ../applications/networking/bittorrentsync { };
