From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/52] python3Packages.yeelight: unpin flit-core
Date: Mon, 28 Dec 2026 20:14:51 +0000
Message-ID: <608646.patch.19f87f1a0e3d@nixpkgs.nixlore.dev>
In-Reply-To: <608646@nixpkgs.nixlore.dev>
References: <608646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608646/commits/19f87f1a0e3d563659acc3992943a35612fee5f6
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228201451.VFHLKz8Zih6vkcPN9q-sMHdPwLKF2heJFY6ST6ZoLf0@z>

---
 pkgs/development/python-modules/yeelight/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/yeelight/default.nix b/pkgs/development/python-modules/yeelight/default.nix
index 033e7761114c..1841f826cc71 100644
--- a/pkgs/development/python-modules/yeelight/default.nix
+++ b/pkgs/development/python-modules/yeelight/default.nix
@@ -19,6 +19,8 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-TrajX5a67MJhtixjnnCJ4aw5NleNHg0gwAORz0NaXiU=";
   };
 
+  pythonRelaxBuildSystem = [ "flit-core" ];
+
   build-system = [ flit-core ];
 
   dependencies = [ ifaddr ];
