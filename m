From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] transmission: add enableCli flag
Date: Fri, 06 Jan 2017 18:04:20 +0000
Message-ID: <21720.patch.30eed5541039@nixpkgs.nixlore.dev>
In-Reply-To: <21720@nixpkgs.nixlore.dev>
References: <21720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21720/commits/30eed5541039ed12d764016e52a4316a97d4c9cf
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/p2p/transmission/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/p2p/transmission/default.nix b/pkgs/applications/networking/p2p/transmission/default.nix
index fcf9225c3aab..102a12c84c16 100644
--- a/pkgs/applications/networking/p2p/transmission/default.nix
+++ b/pkgs/applications/networking/p2p/transmission/default.nix
@@ -2,6 +2,7 @@
 , openssl, curl, libevent, inotify-tools, systemd, zlib
 , enableGTK3 ? false, gtk3
 , enableSystemd ? stdenv.isLinux
+, enableCli ? true
 }:
 
 let
@@ -29,7 +30,7 @@ stdenv.mkDerivation rec {
   '';
 
   configureFlags = [
-      "--enable-cli"
+      ("--enable-cli=" + (if enableCli then "yes" else "no"))
     ]
     ++ optional enableSystemd "--with-systemd-daemon"
     ++ optional enableGTK3 "--with-gtk";
