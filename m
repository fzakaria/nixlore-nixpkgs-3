From: "William Casarin" <bill@casarin.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bookerly: Amazon Kindle font, init at 4.21.0.65
Date: Mon, 22 Aug 2016 22:04:29 +0000
Message-ID: <17925.patch.59d1c52f6854@nixpkgs.nixlore.dev>
In-Reply-To: <17925@nixpkgs.nixlore.dev>
References: <17925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17925/commits/59d1c52f6854b7b00403c503b24b0ff0cff21a5b
X-GitHub-Login: jb55
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/bookerly/default.nix | 31 ++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix      |  2 ++
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/data/fonts/bookerly/default.nix

diff --git a/pkgs/data/fonts/bookerly/default.nix b/pkgs/data/fonts/bookerly/default.nix
new file mode 100644
index 000000000000..acd7935f9ab7
--- /dev/null
+++ b/pkgs/data/fonts/bookerly/default.nix
@@ -0,0 +1,31 @@
+{ stdenv, fetchurl, unzip }:
+
+let apk = fetchurl {
+            url = "http://www.apkmirror.com/wp-content/themes/APKMirror/download.php?id=60658";
+            sha256 = "462e9da7d6eb7cf67aa8abb6f66b522104fa1d7465a10f338ca488a187387490";
+          };
+in stdenv.mkDerivation rec {
+  name = "bookerly-${version}";
+  version = "4.21.0.65";
+
+  buildInputs = [ unzip ];
+
+  phases = [ "unpackPhase" "installPhase" ];
+
+  unpackPhase = ''
+    unzip ${apk}
+    sourceRoot=.
+  '';
+
+  installPhase = ''
+    install -Dm644 -t $out/share/fonts/truetype assets/Bookerly*.ttf
+  '';
+
+  meta = with stdenv.lib; {
+    homepage = "https://play.google.com/store/apps/details?id=com.amazon.kindle";
+    description = "Amazon Kindle fonts";
+    maintainers = with maintainers; [ jb55 ];
+    license = licenses.unfree;
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f34f4ae40cd4..2ba6c1412d26 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11898,6 +11898,8 @@ in
 
   bgnet = callPackage ../data/documentation/bgnet { };
 
+  bookerly = callPackage ../data/fonts/bookerly { };
+
   cacert = callPackage ../data/misc/cacert { };
 
   caladea = callPackage ../data/fonts/caladea {};
