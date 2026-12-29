From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] python3Packages.loca: fix build by using flit-core_3
Date: Tue, 29 Dec 2026 10:23:45 +0000
Message-ID: <608869.patch.f0608e4ca144@nixpkgs.nixlore.dev>
In-Reply-To: <608869@nixpkgs.nixlore.dev>
References: <608869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608869/commits/f0608e4ca144d1c2c326ee85521e4e9e0cfe0263
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229102345.nfzXdvI7m_Ufg5oTJyCg44xY-Wkna-lkMRBPZkxm2ag@z>

Assisted-by: Claude Code (claude-opus-5-6)
---
 pkgs/development/python-modules/loca/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/loca/default.nix b/pkgs/development/python-modules/loca/default.nix
index 4eacdc712f03..9f00f82f7225 100644
--- a/pkgs/development/python-modules/loca/default.nix
+++ b/pkgs/development/python-modules/loca/default.nix
@@ -2,7 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromSourcehut,
-  flit-core,
+  flit-core_3,
 }:
 
 buildPythonPackage rec {
@@ -17,7 +17,7 @@ buildPythonPackage rec {
     hash = "sha256-D/FkukYDAqwwa412lFKVoDb9f+BO/yzDtwE1PniN0tA=";
   };
 
-  nativeBuildInputs = [ flit-core ];
+  nativeBuildInputs = [ flit-core_3 ];
 
   doCheck = false; # all checks are static analyses
   pythonImportsCheck = [ "loca" ];
