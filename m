From: "Florian Brandes" <florian.brandes@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pgadmin: dont check PythonMetadata
Date: Fri, 25 Dec 2026 14:42:58 +0000
Message-ID: <607242.patch.26063ac21ba6@nixpkgs.nixlore.dev>
In-Reply-To: <607242@nixpkgs.nixlore.dev>
References: <607242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607242/commits/26063ac21ba61230fc05b1c1df6e48aab292cb98
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Florian Brandes <florian.brandes@posteo.de>
---
 pkgs/by-name/pg/pgadmin4/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/pg/pgadmin4/package.nix b/pkgs/by-name/pg/pgadmin4/package.nix
index e3c959eb4e0d..b70712380237 100644
--- a/pkgs/by-name/pg/pgadmin4/package.nix
+++ b/pkgs/by-name/pg/pgadmin4/package.nix
@@ -44,6 +44,8 @@ in
 pythonPackages.buildPythonApplication rec {
   inherit pname version src;
   missingHashes = ./missing-hashes.json;
+  # upstream doesn't define Python package name
+  dontCheckPythonMetadata = true;
 
   offlineCache = yarn-berry_4.fetchYarnBerryDeps {
     inherit missingHashes;
