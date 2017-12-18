From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_3/4]_telepathy=5Fmission=5Fcontrol:_5.16.3_=E2=86=92_5.1?= =?utf-8?q?6.4?=
Date: Mon, 18 Dec 2017 04:24:26 +0000
Message-ID: <32793.patch.a5b2c29761bc@nixpkgs.nixlore.dev>
In-Reply-To: <32793@nixpkgs.nixlore.dev>
References: <32793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32793/commits/a5b2c29761bce1da282c0371af1774e866a56a00
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../telepathy/mission-control/default.nix          | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/telepathy/mission-control/default.nix b/pkgs/applications/networking/instant-messengers/telepathy/mission-control/default.nix
index 87ae0210bdae..82485de58fc1 100644
--- a/pkgs/applications/networking/instant-messengers/telepathy/mission-control/default.nix
+++ b/pkgs/applications/networking/instant-messengers/telepathy/mission-control/default.nix
@@ -1,18 +1,17 @@
-{ stdenv, fetchurl, pkgconfig, gnome3, telepathy_glib, libxslt, makeWrapper, upower }:
+{ stdenv, fetchurl, pkgconfig, gnome3, telepathy_glib, libxslt, makeWrapper }:
 
 stdenv.mkDerivation rec {
-  name = "${pname}-5.16.3";
+  name = "${pname}-5.16.4";
   pname = "telepathy-mission-control";
 
   src = fetchurl {
     url = "http://telepathy.freedesktop.org/releases/${pname}/${name}.tar.gz";
-    sha256 = "0zcbx69k0d3p2pjh3g7sa3q2zkd5xchxkqsmlfn3fwxaz0pmsmvi";
+    sha256 = "1jz6wwgsfxixha6ys2hbzbk5faqnj9kh2m5qdlgx5anqgandsscp";
   };
 
-  buildInputs = [ telepathy_glib telepathy_glib.python makeWrapper /*upower*/ ]; # ToDo: optional stuff missing
-  # 5.16.3 won't build with upower-0.99. Arch and Debian choose to disable it
+  buildInputs = [ telepathy_glib telepathy_glib.python ]; # ToDo: optional stuff missing
 
-  nativeBuildInputs = [ pkgconfig libxslt ];
+  nativeBuildInputs = [ pkgconfig libxslt makeWrapper ];
 
   doCheck = true;
 
@@ -24,8 +23,9 @@ stdenv.mkDerivation rec {
 
   meta = with stdenv.lib; {
     description = "An account manager and channel dispatcher for the Telepathy framework";
-    homepage = http://telepathy.freedesktop.org/wiki/;
+    homepage = https://telepathy.freedesktop.org/components/telepathy-mission-control/;
     license = licenses.lgpl21;
+    maintainers = with maintainers; [ jtojnar ];
     platforms = platforms.unix;
   };
 }
