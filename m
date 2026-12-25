From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mcp-server-git: fix build with `pyprojectVersionPatchHook`
Date: Fri, 25 Dec 2026 10:20:54 +0000
Message-ID: <607172.patch.99bfb02c7300@nixpkgs.nixlore.dev>
In-Reply-To: <607172@nixpkgs.nixlore.dev>
References: <607172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607172/commits/99bfb02c73001faffda16c149d1c506240011bb0
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mc/mcp-server-git/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/mc/mcp-server-git/package.nix b/pkgs/by-name/mc/mcp-server-git/package.nix
index d66783bcbe1a..531f4dec913d 100644
--- a/pkgs/by-name/mc/mcp-server-git/package.nix
+++ b/pkgs/by-name/mc/mcp-server-git/package.nix
@@ -20,6 +20,10 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   sourceRoot = "${finalAttrs.src.name}/src/git/";
 
+  nativeBuildInputs = with python3Packages; [
+    pyprojectVersionPatchHook
+  ];
+
   build-system = with python3Packages; [
     hatchling
   ];
