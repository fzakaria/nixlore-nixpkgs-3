From: "Thomas Strobel" <ts468@cam.ac.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vpnc: revert default local port to 500
Date: Wed, 05 Aug 2015 19:57:49 +0000
Message-ID: <9131.patch.466115816402@nixpkgs.nixlore.dev>
In-Reply-To: <9131@nixpkgs.nixlore.dev>
References: <9131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9131/commits/466115816402e7cc902cfe4b7c2001d9076a1da2
X-GitHub-Login: ts468
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/vpnc/default.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/tools/networking/vpnc/default.nix b/pkgs/tools/networking/vpnc/default.nix
index bde93dfdd48a..5d8971e5c6f9 100644
--- a/pkgs/tools/networking/vpnc/default.nix
+++ b/pkgs/tools/networking/vpnc/default.nix
@@ -34,10 +34,6 @@ stdenv.mkDerivation rec {
 
     substituteInPlace "pcf2vpnc" \
       --replace "/usr/bin/perl" "${perl}/bin/perl"
-
-    # use random local port by default to reduce clashes with
-    # other IPSec services like, e.g., strongSwan
-    echo "Local Port 0" >> vpnc.conf
   '';
 
   postInstall = ''
