From: "Dave Churchill" <dave@ninthcuriosity.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emacs: Also allow imagemagick dependency when using withNS
Date: Tue, 16 Jul 2019 12:18:19 +0000
Message-ID: <64901.patch.9339970dbff7@nixpkgs.nixlore.dev>
In-Reply-To: <64901@nixpkgs.nixlore.dev>
References: <64901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64901/commits/9339970dbff75ae1ea6eb3d787ba50189b1b271a
X-GitHub-Login: dgchurchill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows Emacs to be used with imagemagick on macOS.
---
 pkgs/applications/editors/emacs/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/emacs/default.nix b/pkgs/applications/editors/emacs/default.nix
index c2756eab961a..7ae0ecfd7431 100644
--- a/pkgs/applications/editors/emacs/default.nix
+++ b/pkgs/applications/editors/emacs/default.nix
@@ -61,7 +61,8 @@ stdenv.mkDerivation rec {
     ++ lib.optionals stdenv.isLinux [ dbus libselinux systemd ]
     ++ lib.optionals withX
       [ xlibsWrapper libXaw Xaw3d libXpm libpng libjpeg libungif libtiff librsvg libXft
-        imagemagick gconf ]
+        gconf ]
+    ++ lib.optionals (withX || withNS) [ imagemagick ]
     ++ lib.optionals (stdenv.isLinux && withX) [ m17n_lib libotf ]
     ++ lib.optional (withX && withGTK2) gtk2-x11
     ++ lib.optionals (withX && withGTK3) [ gtk3-x11 gsettings-desktop-schemas ]
