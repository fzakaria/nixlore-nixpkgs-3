From: "Uli Baum" <xeji@cat3.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] dbus-glib: diable tests
Date: Wed, 11 Apr 2018 07:38:34 +0000
Message-ID: <38736.patch.5829045fc553@nixpkgs.nixlore.dev>
In-Reply-To: <38736@nixpkgs.nixlore.dev>
References: <38736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38736/commits/5829045fc55302480f6b637127caa1d4fa403695
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Test fails in sandbox due to some path impurity but passes locally.
Not worth fixing since dbus-glib is deprecated.
---
 pkgs/development/libraries/dbus-glib/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/dbus-glib/default.nix b/pkgs/development/libraries/dbus-glib/default.nix
index 5d78e084e983..c8bc96f80fde 100644
--- a/pkgs/development/libraries/dbus-glib/default.nix
+++ b/pkgs/development/libraries/dbus-glib/default.nix
@@ -21,7 +21,7 @@ stdenv.mkDerivation rec {
     configureFlagsArray+=("--exec-prefix=$dev")
   '';
 
-  doCheck = true;
+  doCheck = false;
 
   passthru = { inherit dbus glib; };
 
