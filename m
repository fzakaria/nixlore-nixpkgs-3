From: "Francesco Gazzetta" <francygazz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] facette: mark as broken since it requires internet
Date: Mon, 20 Aug 2018 09:44:25 +0000
Message-ID: <45372.patch.0e0e96384726@nixpkgs.nixlore.dev>
In-Reply-To: <45372@nixpkgs.nixlore.dev>
References: <45372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45372/commits/0e0e96384726b0ec28a5625b1a23db4babaebe87
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It _is_ buildable, just not without an internet connection (like in hydra)
---
 pkgs/servers/monitoring/facette/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/monitoring/facette/default.nix b/pkgs/servers/monitoring/facette/default.nix
index f13fc739be4b..efa62e261b74 100644
--- a/pkgs/servers/monitoring/facette/default.nix
+++ b/pkgs/servers/monitoring/facette/default.nix
@@ -26,5 +26,6 @@ stdenv.mkDerivation rec {
     homepage = https://facette.io/;
     license = licenses.bsd3;
     maintainers = with maintainers; [ fgaz ];
+    broken = true; # not really broken, it just requires an internet connection to build. see #45382
   };
 }
