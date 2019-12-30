From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] rx: restrict builds to x86 targets
Date: Mon, 30 Dec 2019 15:29:28 +0000
Message-ID: <76703.patch.6885a0519262@nixpkgs.nixlore.dev>
In-Reply-To: <76703@nixpkgs.nixlore.dev>
References: <76703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76703/commits/6885a051926236178afe91e4f993fe15f6f6e1d7
X-GitHub-Login: Br1ght0ne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/rx/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/graphics/rx/default.nix b/pkgs/applications/graphics/rx/default.nix
index 434f3abf4190..cc5d00d64ecc 100644
--- a/pkgs/applications/graphics/rx/default.nix
+++ b/pkgs/applications/graphics/rx/default.nix
@@ -40,6 +40,6 @@ rustPlatform.buildRustPackage rec {
     homepage = "https://cloudhead.io/rx/";
     license = licenses.gpl3;
     maintainers = with maintainers; [ minijackson filalex77 ];
-    platforms = platforms.all;
+    platforms = [ "x86_64-linux" ];
   };
 }
