From: "Renaud" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] squirrel-sql: don't pass stdenv as a build input
Date: Fri, 14 Dec 2018 11:32:17 +0000
Message-ID: <52029.patch.453cd1759568@nixpkgs.nixlore.dev>
In-Reply-To: <52029@nixpkgs.nixlore.dev>
References: <52029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52029/commits/453cd1759568e920556d33980422c232397e541a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/database/squirrel-sql/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/database/squirrel-sql/default.nix b/pkgs/development/tools/database/squirrel-sql/default.nix
index 66ef67921a21..548268bb762a 100644
--- a/pkgs/development/tools/database/squirrel-sql/default.nix
+++ b/pkgs/development/tools/database/squirrel-sql/default.nix
@@ -15,7 +15,7 @@ in stdenv.mkDerivation rec {
   };
 
   nativeBuildInputs = [ makeWrapper unzip ];
-  buildInputs = [ jre stdenv ];
+  buildInputs = [ jre ];
 
   unpackPhase = ''
     runHook preUnpack
