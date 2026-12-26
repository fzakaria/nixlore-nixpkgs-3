From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.nkdfu: fix build with flit-core 4
Date: Sat, 26 Dec 2026 18:19:36 +0000
Message-ID: <607719.patch.cd29c2005c34@nixpkgs.nixlore.dev>
In-Reply-To: <607719@nixpkgs.nixlore.dev>
References: <607719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607719/commits/cd29c2005c3408b8d732cd0f16367c9d677536ab
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

flit-core 4 dropped the [tool.flit.metadata] table. Upstream is
archived, so build with flit-core 3.
---
 pkgs/development/python-modules/nkdfu/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/nkdfu/default.nix b/pkgs/development/python-modules/nkdfu/default.nix
index 29756a2d6e86..259c54f21150 100644
--- a/pkgs/development/python-modules/nkdfu/default.nix
+++ b/pkgs/development/python-modules/nkdfu/default.nix
@@ -2,7 +2,7 @@
   lib,
   buildPythonPackage,
   fetchPypi,
-  flit-core,
+  flit-core_3,
   fire,
   tqdm,
   intelhex,
@@ -19,7 +19,7 @@ buildPythonPackage rec {
     hash = "sha256-8l913dOCxHKFtpQ83p9RV3sUlu0oT5PVi14FSuYJ9fg=";
   };
 
-  nativeBuildInputs = [ flit-core ];
+  build-system = [ flit-core_3 ];
 
   propagatedBuildInputs = [
     fire
