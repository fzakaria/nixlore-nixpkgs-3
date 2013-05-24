From: "Song Wenwu" <iyzsong@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] add sxiv-1.1
Date: Fri, 24 May 2013 08:25:39 +0000
Message-ID: <557.patch.325f7a6bb836@nixpkgs.nixlore.dev>
In-Reply-To: <557@nixpkgs.nixlore.dev>
References: <557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557/commits/325f7a6bb836c1e0a36d5e871e3c3992181cc090
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/sxiv/default.nix | 22 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  2 ++
 2 files changed, 24 insertions(+)
 create mode 100644 pkgs/applications/graphics/sxiv/default.nix

diff --git a/pkgs/applications/graphics/sxiv/default.nix b/pkgs/applications/graphics/sxiv/default.nix
new file mode 100644
index 000000000000..26d910943efa
--- /dev/null
+++ b/pkgs/applications/graphics/sxiv/default.nix
@@ -0,0 +1,22 @@
+{ stdenv, fetchurl, libX11, imlib2, giflib }:
+
+stdenv.mkDerivation {
+  name = "sxiv-1.1";
+
+  src = fetchurl {
+    url = "https://github.com/muennich/sxiv/archive/v1.1.tar.gz";
+    name = "sxiv-1.1.tar.gz";
+    sha256 = "0gsqwa1yacsig7ycjrw0sjyrsa9mynfzzbwm1vp2bgk4s9hb08kx";
+  };
+
+  buildInputs = [ libX11 imlib2 giflib ];
+
+  prePatch = ''sed -i "s@/usr/local@$out@" Makefile'';
+
+  meta = {
+    description = "Simple X Image Viewer";
+    homepage = "https://github.com/muennich/sxiv";
+    license = "GPLv2+";
+    platforms = stdenv.lib.platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1a161bfd9094..e72e775685bf 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7911,6 +7911,8 @@ let
 
   st = callPackage ../applications/misc/st { };
 
+  sxiv = callPackage ../applications/graphics/sxiv { };
+
   bittorrentSync = callPackage ../applications/networking/bittorrentsync { };
 
   dropbox = callPackage ../applications/networking/dropbox { };
