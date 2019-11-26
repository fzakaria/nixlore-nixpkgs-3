From: =?utf-8?q?Maciej_Kr=C3=BCger?= <mkg20001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/73] fix: datetime/backward missing
Date: Tue, 26 Nov 2019 03:10:44 +0000
Message-ID: <74242.patch.56f54c808e54@nixpkgs.nixlore.dev>
In-Reply-To: <74242@nixpkgs.nixlore.dev>
References: <74242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74242/commits/56f54c808e54936f72642470c62b0d2c75fbb390
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../cinnamon/cinnamon-control-center/default.nix  | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/pkgs/desktops/cinnamon/cinnamon-control-center/default.nix b/pkgs/desktops/cinnamon/cinnamon-control-center/default.nix
index 8308d88f1c31..0d155b377d2c 100644
--- a/pkgs/desktops/cinnamon/cinnamon-control-center/default.nix
+++ b/pkgs/desktops/cinnamon/cinnamon-control-center/default.nix
@@ -44,6 +44,21 @@ stdenv.mkDerivation rec {
     NOCONFIGURE=1 bash ./autogen.sh
     '';
 
+
+  preBuildPhases = "hackyDatetimeBackward";
+  preInstallPhases = "undoHackyDatetimeBackward";
+
+  # it needs to have access to that file, otherwise we can't run tests after build
+
+  hackyDatetimeBackward = ''
+    mkdir -p $out/share/cinnamon-control-center/
+    ln -s $PWD/panels/datetime $out/share/cinnamon-control-center/
+    '';
+
+  undoHackyDatetimeBackward = ''
+    rm -rfv $out
+    '';
+
   nativeBuildInputs = [ pkgconfig autoreconfHook wrapGAppsHook gettext /*gnome_common*/ intltool libxslt libtool ];
 
   meta = {
