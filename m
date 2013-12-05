From: "Roelof Wobben" <rwobben@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] update patch for cogl to 1.9.6
Date: Thu, 05 Dec 2013 16:37:45 +0000
Message-ID: <1334.patch.644630702c9b@nixpkgs.nixlore.dev>
In-Reply-To: <1334@nixpkgs.nixlore.dev>
References: <1334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1334/commits/644630702c9b91505a11a41775021f7d0f1bd0eb
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 cogl_update.patch | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)
 create mode 100644 cogl_update.patch

diff --git a/cogl_update.patch b/cogl_update.patch
new file mode 100644
index 000000000000..fcb626f791f5
--- /dev/null
+++ b/cogl_update.patch
@@ -0,0 +1,18 @@
+diff --git a/pkgs/development/libraries/cogl/default.nix b/pkgs/development/libraries/cogl/default.nix
+index abb92f7..c1c57a6 100644
+--- a/pkgs/development/libraries/cogl/default.nix
++++ b/pkgs/development/libraries/cogl/default.nix
+@@ -3,11 +3,11 @@
+ , pangoSupport ? true, pango, cairo }:
+ 
+ stdenv.mkDerivation rec {
+-  name = "cogl-1.8.2";
++  name = "cogl-1.9.6";
+ 
+   src = fetchurl {
+-    url = mirror://gnome/sources/cogl/1.8/cogl-1.8.2.tar.xz;
+-    sha256 = "1ix87hz3qxqysqwx58wbc46lzchlmfs08fjzbf3l6mmsqj8gs9pc";
++    url = mirror://gnome/sources/cogl/1.9/cogl-1.9.6.tar.xz;
++    sha256 = "0pq9ah8yqyradinrgcfihw4cb06k1a5p7al9na4rrx63vgmin8s3";
+   };
+ 
