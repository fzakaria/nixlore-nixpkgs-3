From: "rushmorem" <rushmore@webenchanter.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cockroachdb: build only on x86_64-linux
Date: Fri, 23 Sep 2016 10:29:54 +0000
Message-ID: <18872.patch.65198a9082a3@nixpkgs.nixlore.dev>
In-Reply-To: <18872@nixpkgs.nixlore.dev>
References: <18872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18872/commits/65198a9082a32af0e1a4ce35ad4a33c042b74cae
X-GitHub-Login: rushmorem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CockroachDB is failing to build on `x86_64-darwin` according to
Hydra. I don't have a Mac or Windows machine to debug the builds
on so I can't support those.
---
 pkgs/servers/sql/cockroachdb/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/sql/cockroachdb/default.nix b/pkgs/servers/sql/cockroachdb/default.nix
index b640295eac8a..0a5e0d170403 100644
--- a/pkgs/servers/sql/cockroachdb/default.nix
+++ b/pkgs/servers/sql/cockroachdb/default.nix
@@ -27,7 +27,7 @@ buildGoPackage rec {
     homepage = https://www.cockroachlabs.com;
     description = "A scalable, survivable, strongly-consistent SQL database";
     license = licenses.asl20;
-    platforms = [ "x86_64-linux" "x86_64-darwin" "x86_64-cygwin" ];
+    platforms = [ "x86_64-linux" ];
     maintainers = [ maintainers.rushmorem ];
   };
 }
