From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_2/7]_telepathy-mission-control:_5.16.4_=E2=86=92_5.16.5?=
Date: Mon, 28 Oct 2019 01:45:15 +0000
Message-ID: <72133.patch.478744612f82@nixpkgs.nixlore.dev>
In-Reply-To: <72133@nixpkgs.nixlore.dev>
References: <72133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72133/commits/478744612f8293d9fdc73f432fa76ac8a7a058f8
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/TelepathyIM/telepathy-mission-control/blob/telepathy-mission-control-5.16.5/NEWS#L1-L15
---
 .../telepathy/mission-control/default.nix                  | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/telepathy/mission-control/default.nix b/pkgs/applications/networking/instant-messengers/telepathy/mission-control/default.nix
index b94b1c4d6f4e..6d82f86b7519 100644
--- a/pkgs/applications/networking/instant-messengers/telepathy/mission-control/default.nix
+++ b/pkgs/applications/networking/instant-messengers/telepathy/mission-control/default.nix
@@ -3,22 +3,23 @@
 , pkgconfig
 , gnome3
 , telepathy-glib
+, python3
 , libxslt
 , makeWrapper
 }:
 
 stdenv.mkDerivation rec {
   pname = "telepathy-mission-control";
-  version = "5.16.4";
+  version = "5.16.5";
 
   src = fetchurl {
     url = "https://telepathy.freedesktop.org/releases/${pname}/${pname}-${version}.tar.gz";
-    sha256 = "1jz6wwgsfxixha6ys2hbzbk5faqnj9kh2m5qdlgx5anqgandsscp";
+    sha256 = "00xxv38cfdirnfvgyd56m60j0nkmsv5fz6p2ydyzsychicxl6ssc";
   };
 
   buildInputs = [
     telepathy-glib
-    telepathy-glib.python
+    python3
   ]; # ToDo: optional stuff missing
 
   nativeBuildInputs = [
