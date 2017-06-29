From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] adbfs-rootless: limit platform to linux
Date: Thu, 29 Jun 2017 06:47:11 +0000
Message-ID: <26949.patch.fa685441569b@nixpkgs.nixlore.dev>
In-Reply-To: <26949@nixpkgs.nixlore.dev>
References: <26949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26949/commits/fa685441569bfe2ed037fe10ff52825b6a637010
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/mobile/adbfs-rootless/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/mobile/adbfs-rootless/default.nix b/pkgs/development/mobile/adbfs-rootless/default.nix
index 588b10d45a19..38ecfcdf9a90 100644
--- a/pkgs/development/mobile/adbfs-rootless/default.nix
+++ b/pkgs/development/mobile/adbfs-rootless/default.nix
@@ -36,7 +36,6 @@ stdenv.mkDerivation rec {
     inherit (src.meta) homepage;
     license = licenses.bsd3;
     maintainers = with maintainers; [ profpatsch ];
+    platforms = platforms.linux;
   };
-
-
 }
