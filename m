From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] iptstate: nit pick
Date: Mon, 26 Jun 2017 16:36:07 +0000
Message-ID: <26878.patch.dede546fd1c9@nixpkgs.nixlore.dev>
In-Reply-To: <26878@nixpkgs.nixlore.dev>
References: <26878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26878/commits/dede546fd1c9cd2aa57f3f21818ceb8a53e46a12
X-GitHub-Login: akatrevorjay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/iptstate/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/iptstate/default.nix b/pkgs/os-specific/linux/iptstate/default.nix
index c470104bb610..a9be26a20262 100644
--- a/pkgs/os-specific/linux/iptstate/default.nix
+++ b/pkgs/os-specific/linux/iptstate/default.nix
@@ -20,8 +20,7 @@ stdenv.mkDerivation rec {
   };
 
   installPhase = ''
-    mkdir -p $out/bin
-    cp -av iptstate $out/bin/
+    install -m755 -D iptstate $out/bin/iptstate
   '';
 }
 
