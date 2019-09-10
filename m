From: "Peter Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libnotify: use 3rd party patch to support replacing a notification
Date: Tue, 10 Sep 2019 08:15:22 +0000
Message-ID: <68407.patch.ded9954aeac2@nixpkgs.nixlore.dev>
In-Reply-To: <68407@nixpkgs.nixlore.dev>
References: <68407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68407/commits/ded9954aeac21a8aaed272c13bc991764fe04aff
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/libnotify/default.nix           | 20 ++++++++++++++-----
 1 file changed, 15 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/libraries/libnotify/default.nix b/pkgs/development/libraries/libnotify/default.nix
index 59039aadb895..ef05782703a2 100644
--- a/pkgs/development/libraries/libnotify/default.nix
+++ b/pkgs/development/libraries/libnotify/default.nix
@@ -22,10 +22,20 @@ stdenv.mkDerivation rec {
   patches = [
     # Fix darwin build
     # https://gitlab.gnome.org/GNOME/libnotify/merge_requests/9
-    (fetchpatch {
-      url = "https://gitlab.gnome.org/GNOME/libnotify/commit/55eb69247fe2b479ea43311503042fc03bf4e67d.patch";
-      sha256 = "1hlb5b7c5axiyir1i5j2pi94bm2gyr1ybkp6yaqy7yk6iiqlvv50";
-    })
+    (
+      fetchpatch {
+        url = "https://gitlab.gnome.org/GNOME/libnotify/commit/55eb69247fe2b479ea43311503042fc03bf4e67d.patch";
+        sha256 = "1hlb5b7c5axiyir1i5j2pi94bm2gyr1ybkp6yaqy7yk6iiqlvv50";
+      }
+    )
+
+    # add support for replacing an existing notification
+    (
+      fetchpatch {
+        url = "https://launchpadlibrarian.net/105791133/print-and-replace-id-v3.patch";
+        sha256 = "1lfk5msv81brz7f7srxi4s4l02nasskzmpq0b9ch8hbn79z86g0b";
+      }
+    )
   ];
 
   mesonFlags = [
@@ -55,8 +65,8 @@ stdenv.mkDerivation rec {
   };
 
   meta = with stdenv.lib; {
-    homepage = https://developer.gnome.org/notification-spec/;
     description = "A library that sends desktop notifications to a notification daemon";
+    homepage = "https://developer.gnome.org/notification-spec/";
     platforms = platforms.unix;
     maintainers = gnome3.maintainers;
     license = licenses.lgpl21;
