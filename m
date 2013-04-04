From: "Michael Raskin" <7c6f434c@mail.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/85] ARMv7 seems to need special ARM unpacking procedure, too
Date: Thu, 04 Apr 2013 13:57:24 +0000
Message-ID: <444.patch.bbc494644f1c@nixpkgs.nixlore.dev>
In-Reply-To: <444@nixpkgs.nixlore.dev>
References: <444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444/commits/bbc494644f1c10bb7ecf60dd6bd5cf72cb98e223
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/linux/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/stdenv/linux/default.nix b/pkgs/stdenv/linux/default.nix
index 5d9a0cf750ac..45ba2c588113 100644
--- a/pkgs/stdenv/linux/default.nix
+++ b/pkgs/stdenv/linux/default.nix
@@ -58,9 +58,10 @@ rec {
     builder = bootstrapFiles.sh;
 
     args =
-      if (system == "armv5tel-linux" || system == "armv6l-linux")
-      then [ ./scripts/unpack-bootstrap-tools-arm.sh ]
-      else [ ./scripts/unpack-bootstrap-tools.sh ];
+      if (system == "armv5tel-linux" || system == "armv6l-linux" 
+        || system == "armv7l-linux")
+      then ./scripts/unpack-bootstrap-tools-arm.sh
+      else ./scripts/unpack-bootstrap-tools.sh;
 
     inherit (bootstrapFiles) bzip2 mkdir curl cpio;
 
