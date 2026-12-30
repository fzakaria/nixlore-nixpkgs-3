From: "Andreas Wendleder" <andreas.wendleder@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] pdk-ciel: 3.2.0 -> 3.3.0
Date: Wed, 30 Dec 2026 13:33:02 +0000
Message-ID: <609431.patch.c7d89e20cd8d@nixpkgs.nixlore.dev>
In-Reply-To: <609431@nixpkgs.nixlore.dev>
References: <609431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609431/commits/c7d89e20cd8d0fe139229fc61b06cf02262f610f
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Sonnet 5.6, claude-sonnet-5-6)
Co-Authored-By: Claude Sonnet 5.6 <noreply@anthropic.com>
Claude-Session: https://claude.ai/code/session_015nagR3thVVbRLcqE9rSr6w
---
 pkgs/by-name/pd/pdk-ciel/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pd/pdk-ciel/package.nix b/pkgs/by-name/pd/pdk-ciel/package.nix
index 625ac8d3e5cb..205b7ddc3ab1 100644
--- a/pkgs/by-name/pd/pdk-ciel/package.nix
+++ b/pkgs/by-name/pd/pdk-ciel/package.nix
@@ -7,14 +7,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "ciel";
-  version = "3.2.0";
+  version = "3.3.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "fossi-foundation";
     repo = "ciel";
     tag = finalAttrs.version;
-    hash = "sha256-IEeNYjmA7geiHCVzjadDzy77STbbWmie47HF63bqMqk=";
+    hash = "sha256-9u0gnZGP8d7yvDSZy6wWPMBzL4RW5ISbjqTCAYPx+o0=";
   };
 
   build-system = [ python3Packages.poetry-core ];
@@ -26,7 +26,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
   dependencies = with python3Packages; [
     pyyaml
     click
-    httpx
+    httpx2
     pcpp
     rich
     zstandard
