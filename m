From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/59] python3Packages.skyboxremote: unpin flit-core
Date: Mon, 28 Dec 2026 20:14:54 +0000
Message-ID: <608646.patch.13b503dc2198@nixpkgs.nixlore.dev>
In-Reply-To: <608646@nixpkgs.nixlore.dev>
References: <608646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608646/commits/13b503dc2198ccfb8eb859d62eb3f2d0f0f5e468
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228201454.Kle-4ApBEJkCPR-ucErQzMechZc-thYOS5CRNuHknyM@z>

---
 pkgs/development/python-modules/skyboxremote/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/skyboxremote/default.nix b/pkgs/development/python-modules/skyboxremote/default.nix
index a311e22c7d43..02c7c4bb41de 100644
--- a/pkgs/development/python-modules/skyboxremote/default.nix
+++ b/pkgs/development/python-modules/skyboxremote/default.nix
@@ -19,6 +19,8 @@ buildPythonPackage rec {
     hash = "sha256-GgRUMGnU91UQm9LNctYhHfRmfFujfc8fXc9KSwLrNBM=";
   };
 
+  pythonRelaxBuildSystem = [ "flit-core" ];
+
   build-system = [ flit-core ];
 
   optional-dependencies = {
