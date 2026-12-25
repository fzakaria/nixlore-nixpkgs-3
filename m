From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mcp-server-time: fix build with `pyprojectVersionPatchHook`
Date: Fri, 25 Dec 2026 10:27:22 +0000
Message-ID: <607174.patch.1a2324b51632@nixpkgs.nixlore.dev>
In-Reply-To: <607174@nixpkgs.nixlore.dev>
References: <607174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607174/commits/1a2324b516324c59167fc1b6998822329b3f3186
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mc/mcp-server-time/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/mc/mcp-server-time/package.nix b/pkgs/by-name/mc/mcp-server-time/package.nix
index 0153e4de91d0..46bf695e5957 100644
--- a/pkgs/by-name/mc/mcp-server-time/package.nix
+++ b/pkgs/by-name/mc/mcp-server-time/package.nix
@@ -19,6 +19,10 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   sourceRoot = "${finalAttrs.src.name}/src/time/";
 
+  nativeBuildInputs = with python3Packages; [
+    pyprojectVersionPatchHook
+  ];
+
   build-system = with python3Packages; [
     hatchling
   ];
