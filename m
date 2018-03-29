From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <vcunat@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] Revert "systemd: use stable tree"
Date: Thu, 29 Mar 2018 16:45:46 +0000
Message-ID: <38054.patch.b39bb9beadd5@nixpkgs.nixlore.dev>
In-Reply-To: <38054@nixpkgs.nixlore.dev>
References: <38054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38054/commits/b39bb9beadd58c7d8463f8e9447f1e6991debdb4
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 48856a91c02b456c80c37c863d8610090b38707a.
---
 pkgs/os-specific/linux/systemd/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
index 8f97854bd9d7..340ea13921e1 100644
--- a/pkgs/os-specific/linux/systemd/default.nix
+++ b/pkgs/os-specific/linux/systemd/default.nix
@@ -20,13 +20,11 @@ in stdenv.mkDerivation rec {
   version = "238";
   name = "systemd-${version}";
 
-  # When updating, use https://github.com/systemd/systemd-stable tree, not the development one!
-  # Also fresh patches should be cherry-picked from that tree to our current one.
   src = fetchFromGitHub {
     owner = "NixOS";
     repo = "systemd";
-    rev = "3a439bcdb5706dbb44215ef4e70f07b09aaac040";
-    sha256 = "0qkk5891068pkxmxqvm07bwl597i8lfp89c23yxp11m21cjq0f4b";
+    rev = "243d65d38f2df82d4a39f6a9970337803dff65a1";
+    sha256 = "098hxlkh6q17rxa178adylksxnnd4x9rxb8amjnlbiydcc6kaa5n";
   };
 
   outputs = [ "out" "lib" "man" "dev" ];
