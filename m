From: "Tobias Koller" <338484721+tobias-pocket@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.aiormq: 9.6.4 -> 7.2.8
Date: Thu, 31 Dec 2026 07:17:02 +0000
Message-ID: <609730.patch.ea35cec9f32b@nixpkgs.nixlore.dev>
In-Reply-To: <609730@nixpkgs.nixlore.dev>
References: <609730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609730/commits/ea35cec9f32b5270a69cd3ccc5199018a1d69cc8
X-GitHub-Login: tobias-pocket
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

9.6.4 was a mistakenly published release that upstream has since
yanked (mosquito/aiormq#229); the current upstream release is 7.2.8.

7.2.8 accepts the packaged pamqp 6.0.0, so drop pythonRelaxDeps.
Also update the uv_build constraint patch, which no longer matched,
and make it fail loudly if it stops matching again.

Fixes #608543
---
 pkgs/development/python-modules/aiormq/default.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/aiormq/default.nix b/pkgs/development/python-modules/aiormq/default.nix
index 189c07b708a7..7a840469e17d 100644
--- a/pkgs/development/python-modules/aiormq/default.nix
+++ b/pkgs/development/python-modules/aiormq/default.nix
@@ -10,23 +10,21 @@
 
 buildPythonPackage rec {
   pname = "aiormq";
-  version = "9.6.4";
+  version = "7.2.8";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mosquito";
     repo = "aiormq";
     tag = version;
-    hash = "sha256-GFeOwjSQ1+nxP9hgNoELoEInTmhhO0JnNeoe2qfWNcg=";
+    hash = "sha256-7vSCS6mnT61dgjDFIBVltynmj7oFNsRJeQMMPRyVf8Y=";
   };
 
   postPatch = ''
     substituteInPlace pyproject.toml \
-      --replace "uv_build>=0.10.4,<0.11.0" uv_build
+      --replace-fail "uv_build>=0.12.19,<0.13" uv_build
   '';
 
-  pythonRelaxDeps = [ "pamqp" ];
-
   build-system = [ uv-build ];
 
   nativeBuildInputs = [ pyprojectVersionPatchHook ];
