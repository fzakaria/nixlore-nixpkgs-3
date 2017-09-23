From: "gnidorah" <gnidorah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] termite: fix fonts in wayland
Date: Sat, 23 Sep 2017 16:41:39 +0000
Message-ID: <29706.patch.42dcf914d13e@nixpkgs.nixlore.dev>
In-Reply-To: <29706@nixpkgs.nixlore.dev>
References: <29706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29706/commits/42dcf914d13e16df9180cf9b270211263c4de88f
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/termite/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/applications/misc/termite/default.nix b/pkgs/applications/misc/termite/default.nix
index 837d736d10dd..9aba91ba5411 100644
--- a/pkgs/applications/misc/termite/default.nix
+++ b/pkgs/applications/misc/termite/default.nix
@@ -19,6 +19,8 @@ let
 
     buildInputs = [ pkgconfig vte gtk3 ncurses ];
 
+    nativeBuildInputs = [ makeWrapper ];
+
     outputs = [ "out" "terminfo" ];
 
     postInstall = ''
@@ -27,6 +29,9 @@ let
 
       mkdir -p $out/nix-support
       echo "$terminfo" >> $out/nix-support/propagated-user-env-packages
+
+      wrapProgram $out/bin/termite \
+        --prefix XDG_DATA_DIRS : "$GSETTINGS_SCHEMAS_PATH"
     '';
 
     meta = with stdenv.lib; {
