From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/11] samba3: add license
Date: Wed, 14 Nov 2018 22:47:50 +0000
Message-ID: <50371.patch.b868f24475e2@nixpkgs.nixlore.dev>
In-Reply-To: <50371@nixpkgs.nixlore.dev>
References: <50371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50371/commits/b868f24475e26cce6edd73c280a8651a75043484
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/samba/3.x.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/samba/3.x.nix b/pkgs/servers/samba/3.x.nix
index 4d9fc46dcf7f..1f432c189880 100644
--- a/pkgs/servers/samba/3.x.nix
+++ b/pkgs/servers/samba/3.x.nix
@@ -87,10 +87,11 @@ stdenv.mkDerivation rec {
     '' # */
     + stdenv.lib.optionalString (configDir == "") "touch $out/lib/smb.conf";
 
-  meta = {
+  meta = with stdenv.lib; {
     homepage = https://www.samba.org/;
     description = "The standard Windows interoperability suite of programs for Linux and Unix";
-    platforms = stdenv.lib.platforms.linux;
+    platforms = platforms.linux;
+    license = licenses.gpl3;
     knownVulnerabilities = [
       "Numerous CVEs and no patches from upstream for 3.x since 2014."
     ];
