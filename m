From: "Simonas Kazlauskas" <git@kazlauskas.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] atk: Fix buildInputs vs nativeBuildInputs
Date: Tue, 26 May 2020 20:46:50 +0000
Message-ID: <88979.patch.d68061a5d782@nixpkgs.nixlore.dev>
In-Reply-To: <88979@nixpkgs.nixlore.dev>
References: <88979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88979/commits/d68061a5d7822b2a82137eecbfdc9bfe59136b91
X-GitHub-Login: nagisa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/atk/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/atk/default.nix b/pkgs/development/libraries/atk/default.nix
index b54ba5313011..3fa9529624b6 100644
--- a/pkgs/development/libraries/atk/default.nix
+++ b/pkgs/development/libraries/atk/default.nix
@@ -17,9 +17,12 @@ stdenv.mkDerivation rec {
 
   outputs = [ "out" "dev" ];
 
-  buildInputs = stdenv.lib.optional stdenv.isDarwin fixDarwinDylibNames;
+  buildInputs = [
+    gobject-introspection
+    glib
+  ] ++ stdenv.lib.optional stdenv.isDarwin fixDarwinDylibNames;
 
-  nativeBuildInputs = [ meson ninja pkgconfig gettext gobject-introspection glib ];
+  nativeBuildInputs = [ meson ninja pkgconfig gettext ];
 
   propagatedBuildInputs = [
     # Required by atk.pc
