From: "Benjamin Sparks" <b.sparks@alugha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 004/100] python3Packages.wtforms-htmx-components: substituteInPlace -> pythonRelaxBuildSystem for uv_build
Date: Mon, 28 Dec 2026 03:20:05 +0000
Message-ID: <608326.patch.27f11ff04da5@nixpkgs.nixlore.dev>
In-Reply-To: <608326@nixpkgs.nixlore.dev>
References: <608326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608326/commits/27f11ff04da57ddfb0e5d5e653606289747d8ba6
X-GitHub-Login: alejandro-angulo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228032005.MUw6-0ZKG6rqwpsFJAC_bpRa4PjLy6pAaTnteadBFmc@z>

---
 .../python-modules/wtforms-htmx-components/default.nix       | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/wtforms-htmx-components/default.nix b/pkgs/development/python-modules/wtforms-htmx-components/default.nix
index aa635c0b54ae..dfb838a7fcfb 100644
--- a/pkgs/development/python-modules/wtforms-htmx-components/default.nix
+++ b/pkgs/development/python-modules/wtforms-htmx-components/default.nix
@@ -22,10 +22,7 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-1bPQpG8AFP5yNKubFNAHw+Y4kDxpPjFVZ+mA4XJyucc=";
   };
 
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail 'uv_build>=0.13.1,<0.14' 'uv_build'
-  '';
+  pythonRelaxBuildSystem = [ "uv_build" ];
 
   build-system = [
     uv-build
