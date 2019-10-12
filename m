From: "Daniel Frank" <git@danielfrank.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kicad-512 aarch64 building test - do not merge
Date: Sat, 12 Oct 2019 22:09:14 +0000
Message-ID: <71059.patch.f3e80431a31b@nixpkgs.nixlore.dev>
In-Reply-To: <71059@nixpkgs.nixlore.dev>
References: <71059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71059/commits/f3e80431a31b53ff5f1674fcd22f1eb74a9f0c04
X-GitHub-Login: tokudan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/electronics/kicad/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/science/electronics/kicad/default.nix b/pkgs/applications/science/electronics/kicad/default.nix
index bd57e355c757..2136156c790e 100644
--- a/pkgs/applications/science/electronics/kicad/default.nix
+++ b/pkgs/applications/science/electronics/kicad/default.nix
@@ -101,6 +101,7 @@ in stdenv.mkDerivation rec {
     for module in $modules; do
       lndir $module/share $out/share
     done
+    true
   '';
 
   preFixup = ''
