From: "Daniel Frank" <git@danielfrank.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] kicad: mark is broken on aarch64 due to some neon issue.
Date: Thu, 26 Sep 2019 20:35:45 +0000
Message-ID: <69584.patch.7602a107524d@nixpkgs.nixlore.dev>
In-Reply-To: <69584@nixpkgs.nixlore.dev>
References: <69584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69584/commits/7602a107524dcf494b5b5f6f0fc88f1db6b1a906
X-GitHub-Login: tokudan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/electronics/kicad/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/science/electronics/kicad/default.nix b/pkgs/applications/science/electronics/kicad/default.nix
index bd57e355c757..86d4e2a3aaca 100644
--- a/pkgs/applications/science/electronics/kicad/default.nix
+++ b/pkgs/applications/science/electronics/kicad/default.nix
@@ -116,5 +116,6 @@ in stdenv.mkDerivation rec {
     license = licenses.gpl2;
     maintainers = with maintainers; [ berce ];
     platforms = with platforms; linux;
+    broken = stdenv.isAarch64;
   };
 }
