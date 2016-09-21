From: "rushmorem" <rushmore@webenchanter.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cockroachdb: limit platforms to those supported upstream
Date: Wed, 21 Sep 2016 14:55:56 +0000
Message-ID: <18813.patch.c3979068ca4e@nixpkgs.nixlore.dev>
In-Reply-To: <18813@nixpkgs.nixlore.dev>
References: <18813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18813/commits/c3979068ca4e233bca498190e422cbea7cd16d1a
X-GitHub-Login: rushmorem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/cockroachdb/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/sql/cockroachdb/default.nix b/pkgs/servers/sql/cockroachdb/default.nix
index ab50cbb1d5cb..b640295eac8a 100644
--- a/pkgs/servers/sql/cockroachdb/default.nix
+++ b/pkgs/servers/sql/cockroachdb/default.nix
@@ -27,6 +27,7 @@ buildGoPackage rec {
     homepage = https://www.cockroachlabs.com;
     description = "A scalable, survivable, strongly-consistent SQL database";
     license = licenses.asl20;
+    platforms = [ "x86_64-linux" "x86_64-darwin" "x86_64-cygwin" ];
     maintainers = [ maintainers.rushmorem ];
   };
 }
