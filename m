From: "codyopel" <codyopel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wavpack: add package
Date: Tue, 17 Feb 2015 12:32:17 +0000
Message-ID: <6396.patch.1435e6975810@nixpkgs.nixlore.dev>
In-Reply-To: <6396@nixpkgs.nixlore.dev>
References: <6396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6396/commits/1435e697581050870e90471afa3b2d7e7d431c0d
X-GitHub-Login: codyopel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/libraries/wavpack/default.nix | 19 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 21 insertions(+)
 create mode 100644 pkgs/development/libraries/wavpack/default.nix

diff --git a/pkgs/development/libraries/wavpack/default.nix b/pkgs/development/libraries/wavpack/default.nix
new file mode 100644
index 000000000000..4bfcd3569496
--- /dev/null
+++ b/pkgs/development/libraries/wavpack/default.nix
@@ -0,0 +1,19 @@
+{ stdenv, fetchurl }:
+
+stdenv.mkDerivation rec {
+  name = "wavpack-${version}";
+  version = "4.70.0";
+
+  src = fetchurl {
+    url = "http://www.wavpack.com/${name}.tar.bz2";
+    sha256 = "191h8hv8qk72hfh1crg429i9yq3cminwqb249sy9zadbn1wy7b9c";
+  };
+
+  meta = with stdenv.lib; {
+    description = "Hybrid audio compression format";
+    homepage    = http://www.wavpack.com/;
+    license     = licenses.bsd3;
+    platforms   = platforms.linux;
+    maintainers = with maintainers; [ codyopel ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index cc57f18024ad..1003c34a9641 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7416,6 +7416,8 @@ let
     libpng = libpng12;
   };
 
+  wavpack = callPackage ../development/libraries/wavpack { };
+
   wayland = callPackage ../development/libraries/wayland { };
 
   webkit = webkitgtk;
