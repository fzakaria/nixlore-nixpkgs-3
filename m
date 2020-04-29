From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gtk3: fix version number in pkg-config file
Date: Wed, 29 Apr 2020 05:03:17 +0000
Message-ID: <86287.patch.9843e5378e70@nixpkgs.nixlore.dev>
In-Reply-To: <86287@nixpkgs.nixlore.dev>
References: <86287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86287/commits/9843e5378e70952b0a91545a5678cdd682e92036
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/gtk/3.x.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/libraries/gtk/3.x.nix b/pkgs/development/libraries/gtk/3.x.nix
index a3fe432017c3..4d2eca680f1c 100644
--- a/pkgs/development/libraries/gtk/3.x.nix
+++ b/pkgs/development/libraries/gtk/3.x.nix
@@ -73,6 +73,12 @@ stdenv.mkDerivation rec {
 
     # https://gitlab.gnome.org/GNOME/gtk/merge_requests/1002
     ./patches/01-build-Fix-path-handling-in-pkgconfig.patch
+
+    (fetchpatch {
+      name = "fix-version-in-meson-build.patch";
+      url = "https://gitlab.gnome.org/GNOME/gtk/-/commit/bcf08abef0981456fd8400707431826e6473a63a.patch";
+      sha256 = "0j3ggmi0bs0xilfk3xfm37q3ynpwgwm2shv7xjfyjgxd4r4z268n";
+    })
   ] ++ optionals stdenv.isDarwin [
     # X11 module requires <gio/gdesktopappinfo.h> which is not installed on Darwin
     # let’s drop that dependency in similar way to how other parts of the library do it
