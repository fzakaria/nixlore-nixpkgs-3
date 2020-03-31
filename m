From: "David Wood" <david@davidtw.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] franz: 5.4.1 -> 5.5.0-beta.1
Date: Tue, 31 Mar 2020 10:28:48 +0000
Message-ID: <83867.patch.cc6077175deb@nixpkgs.nixlore.dev>
In-Reply-To: <83867@nixpkgs.nixlore.dev>
References: <83867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83867/commits/cc6077175debbc457c28a3714f29aed2ff15d9cd
X-GitHub-Login: davidtwco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/instant-messengers/franz/default.nix           | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/franz/default.nix b/pkgs/applications/networking/instant-messengers/franz/default.nix
index 605550beb50e..d5479f7508c1 100644
--- a/pkgs/applications/networking/instant-messengers/franz/default.nix
+++ b/pkgs/applications/networking/instant-messengers/franz/default.nix
@@ -3,13 +3,13 @@
 , gnome2, dbus, nss, nspr, alsaLib, cups, expat, udev, libnotify, xdg_utils }:
 
 let
-  version = "5.4.1";
+  version = "5.5.0-beta.1";
 in stdenv.mkDerivation {
   pname = "franz";
   inherit version;
   src = fetchurl {
     url = "https://github.com/meetfranz/franz/releases/download/v${version}/franz_${version}_amd64.deb";
-    sha256 = "1g1z5zjm9l081hpqslfc4h7pqh4k76ccmlz71r21204wy630mw6h";
+    sha256 = "03jh1y2hp98fkdm35qafpi92b8afb0jsrsmj2wwym6hvjckhmma9";
   };
 
   # don't remove runtime deps
