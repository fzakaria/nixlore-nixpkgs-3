From: "Benjamin Sparks" <b.sparks@alugha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 064/100] python3Packages.graphql-core: substituteInPlace -> pythonRelaxBuildSystem for uv_build
Date: Sat, 26 Dec 2026 19:34:31 +0000
Message-ID: <607736.patch.634947c8987f@nixpkgs.nixlore.dev>
In-Reply-To: <607736@nixpkgs.nixlore.dev>
References: <607736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607736/commits/634947c8987f8524caa047cfd0acde876b4a825f
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/graphql-core/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/graphql-core/default.nix b/pkgs/development/python-modules/graphql-core/default.nix
index 02c85b8a6696..9a9b18a37e77 100644
--- a/pkgs/development/python-modules/graphql-core/default.nix
+++ b/pkgs/development/python-modules/graphql-core/default.nix
@@ -25,10 +25,11 @@ buildPythonPackage rec {
   postPatch = ''
     # avoid big pytest-benchmark dependency
     substituteInPlace pyproject.toml \
-      --replace-fail "addopts = \"--benchmark-disable\"" "" \
-      --replace-fail "uv_build>=0.12,<0.13" "uv_build"
+      --replace-fail "addopts = \"--benchmark-disable\"" ""
   '';
 
+  pythonRelaxBuildSystem = [ "uv_build" ];
+
   build-system = [
     uv-build
   ];
