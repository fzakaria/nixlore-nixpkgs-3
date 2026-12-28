From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/73] python3Packages.skyboxremote: unpin flit-core
Date: Mon, 28 Dec 2026 20:14:53 +0000
Message-ID: <608646.patch.685ac5741f56@nixpkgs.nixlore.dev>
In-Reply-To: <608646@nixpkgs.nixlore.dev>
References: <608646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608646/commits/685ac5741f56196ca303d8d2c8601e4fd8c96eae
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
