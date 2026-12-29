From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.apispec-webframeworks: relax flit-core build-system
Date: Tue, 29 Dec 2026 17:01:53 +0000
Message-ID: <609014.patch.2e3540d2706b@nixpkgs.nixlore.dev>
In-Reply-To: <609014@nixpkgs.nixlore.dev>
References: <609014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609014/commits/2e3540d2706b29301b6c8d3a38eee7f65c7425c6
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/apispec-webframeworks/default.nix            | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/apispec-webframeworks/default.nix b/pkgs/development/python-modules/apispec-webframeworks/default.nix
index be3069c42f0b..b680394f9441 100644
--- a/pkgs/development/python-modules/apispec-webframeworks/default.nix
+++ b/pkgs/development/python-modules/apispec-webframeworks/default.nix
@@ -26,6 +26,8 @@ buildPythonPackage rec {
 
   build-system = [ flit-core ];
 
+  pythonRelaxBuildSystem = [ "flit-core" ];
+
   dependencies = [ apispec ] ++ apispec.optional-dependencies.yaml;
 
   nativeCheckInputs = [
