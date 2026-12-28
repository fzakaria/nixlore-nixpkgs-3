From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/74] python3Packages.pysmarlaapi: unpin flit-core
Date: Mon, 28 Dec 2026 20:15:06 +0000
Message-ID: <608646.patch.20186cd20b71@nixpkgs.nixlore.dev>
In-Reply-To: <608646@nixpkgs.nixlore.dev>
References: <608646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608646/commits/20186cd20b7118aa92b8be6a7a098125efe14e19
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228201506.ZNMU4tjXHa4Fgcj4A1cbMr-AuJq-IziFnJXGxq_X8i8@z>

---
 pkgs/development/python-modules/pysmarlaapi/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/pysmarlaapi/default.nix b/pkgs/development/python-modules/pysmarlaapi/default.nix
index 0dd8b76cdba3..43c90ff95242 100644
--- a/pkgs/development/python-modules/pysmarlaapi/default.nix
+++ b/pkgs/development/python-modules/pysmarlaapi/default.nix
@@ -20,6 +20,8 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-teRdxYe9thM22tZ09FHxOxxzy4gcfJBAylgpk34ISTk=";
   };
 
+  pythonRelaxBuildSystem = [ "flit-core" ];
+
   build-system = [ flit-core ];
 
   pythonRelaxDeps = true;
