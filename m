From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] garmindb: fix build
Date: Fri, 25 Dec 2026 18:40:09 +0000
Message-ID: <607335.patch.b4a8fee2e8cb@nixpkgs.nixlore.dev>
In-Reply-To: <607335@nixpkgs.nixlore.dev>
References: <607335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607335/commits/b4a8fee2e8cba8d18684e7683c836e0209ae6dca
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/ga/garmindb/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ga/garmindb/package.nix b/pkgs/by-name/ga/garmindb/package.nix
index f03643b936df..b67716bf4333 100644
--- a/pkgs/by-name/ga/garmindb/package.nix
+++ b/pkgs/by-name/ga/garmindb/package.nix
@@ -19,6 +19,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   pythonRelaxDeps = [
     "sqlalchemy"
+    "python-dateutil"
     "cached-property"
     "garminconnect"
     "tqdm"
