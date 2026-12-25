From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] rivalcfg: fix build with flit-core 4
Date: Fri, 25 Dec 2026 23:50:23 +0000
Message-ID: <607451.patch.72209ba104f1@nixpkgs.nixlore.dev>
In-Reply-To: <607451@nixpkgs.nixlore.dev>
References: <607451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607451/commits/72209ba104f12185ba183a2071405eb7f1a34e7c
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-6)
---
 pkgs/by-name/ri/rivalcfg/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ri/rivalcfg/package.nix b/pkgs/by-name/ri/rivalcfg/package.nix
index c9d3c7357b94..0cebc2430c6e 100644
--- a/pkgs/by-name/ri/rivalcfg/package.nix
+++ b/pkgs/by-name/ri/rivalcfg/package.nix
@@ -16,6 +16,8 @@ python3Packages.buildPythonPackage rec {
     sha256 = "sha256-MUbt8beVG6UjpLFqxGC8nTaSswvHN3PJ/jE28BBL8bs=";
   };
 
+  pythonRelaxBuildSystem = [ "flit-core" ];
+
   build-system = with python3Packages; [ flit-core ];
 
   dependencies = with python3Packages; [
