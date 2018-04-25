From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] sarasa-gothic: disable hydra build due its size
Date: Wed, 25 Apr 2018 11:52:54 +0000
Message-ID: <39477.patch.0c02d1539465@nixpkgs.nixlore.dev>
In-Reply-To: <39477@nixpkgs.nixlore.dev>
References: <39477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39477/commits/0c02d1539465b263e16b1f946c03e3f023e2159e
X-GitHub-Login: ChengCat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build is i/o bound
---
 pkgs/data/fonts/sarasa-gothic/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/data/fonts/sarasa-gothic/default.nix b/pkgs/data/fonts/sarasa-gothic/default.nix
index 8d2afbcf80dd..0d0ff700a303 100644
--- a/pkgs/data/fonts/sarasa-gothic/default.nix
+++ b/pkgs/data/fonts/sarasa-gothic/default.nix
@@ -26,5 +26,7 @@ stdenv.mkDerivation rec {
     license = licenses.ofl;
     maintainers = [ maintainers.ChengCat ];
     platforms = platforms.all;
+    # large package, mainly i/o bound
+    hydraPlatforms = [];
   };
 }
