From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mcp-server-fetch: fix build with `pyprojectVersionPatchHook`
Date: Fri, 25 Dec 2026 10:27:23 +0000
Message-ID: <607174.patch.2bfde5d35834@nixpkgs.nixlore.dev>
In-Reply-To: <607174@nixpkgs.nixlore.dev>
References: <607174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607174/commits/2bfde5d358343961686b87da7b3abd8cd22acf34
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mc/mcp-server-fetch/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/mc/mcp-server-fetch/package.nix b/pkgs/by-name/mc/mcp-server-fetch/package.nix
index 4b364f597e5f..0792647767ec 100644
--- a/pkgs/by-name/mc/mcp-server-fetch/package.nix
+++ b/pkgs/by-name/mc/mcp-server-fetch/package.nix
@@ -18,6 +18,10 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   sourceRoot = "${finalAttrs.src.name}/src/fetch/";
 
+  nativeBuildInputs = with python3Packages; [
+    pyprojectVersionPatchHook
+  ];
+
   build-system = with python3Packages; [
     hatchling
   ];
