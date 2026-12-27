From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.seekpath: fix build
Date: Sun, 27 Dec 2026 04:02:51 +0000
Message-ID: <607893.patch.be9166cffe07@nixpkgs.nixlore.dev>
In-Reply-To: <607893@nixpkgs.nixlore.dev>
References: <607893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607893/commits/be9166cffe07ce9b68ca80e943cc26b53fca1fc6
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/development/python-modules/seekpath/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/seekpath/default.nix b/pkgs/development/python-modules/seekpath/default.nix
index e526b3c01bf3..fad98b88aeb0 100644
--- a/pkgs/development/python-modules/seekpath/default.nix
+++ b/pkgs/development/python-modules/seekpath/default.nix
@@ -24,6 +24,8 @@ buildPythonPackage rec {
 
   env.LC_ALL = "en_US.utf-8";
 
+  pythonRelaxBuildSystem = [ "flit-core" ];
+
   build-system = [ flit-core ];
 
   dependencies = [
