From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] adapta: remove unrecognized flags, be explicit about what we want
Date: Mon, 01 Oct 2018 19:11:23 +0000
Message-ID: <47619.patch.431688a55ad6@nixpkgs.nixlore.dev>
In-Reply-To: <47619@nixpkgs.nixlore.dev>
References: <47619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47619/commits/431688a55ad68f652e8570af0aa960eb181362ee
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also while visiting this:
* enable plank support! :)
* enable parallel build (not make-based parallelism) since we're
  providing the 'parallel' utility it wants for that purpose already.
---
 pkgs/misc/themes/adapta/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/misc/themes/adapta/default.nix b/pkgs/misc/themes/adapta/default.nix
index 0c144b567418..d12cc95a32b7 100644
--- a/pkgs/misc/themes/adapta/default.nix
+++ b/pkgs/misc/themes/adapta/default.nix
@@ -34,9 +34,10 @@ stdenv.mkDerivation rec {
   postPatch = "patchShebangs .";
 
   configureFlags = [
-    "--disable-gtk_legacy"
-    "--disable-gtk_next"
-    "--disable-unity"
+    "--disable-gtk_next" # GTK 4.0
+    "--enable-gnome"
+    "--enable-parallel"
+    "--enable-plank"
   ];
 
   meta = with stdenv.lib; {
