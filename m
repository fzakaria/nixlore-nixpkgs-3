From: "Nick Sweeting" <git@sweeting.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] {abxbus-js,mercury-parser}: enable structured attributes and strict dependencies
Date: Thu, 17 Dec 2026 11:13:28 +0000
Message-ID: <603641.patch.75c0d1d5acdd@nixpkgs.nixlore.dev>
In-Reply-To: <603641@nixpkgs.nixlore.dev>
References: <603641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603641/commits/75c0d1d5acdd11de51b2ce0d93cb7a6f0a45ca30
X-GitHub-Login: pirate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261217111328.6O6Cx_CLdGGRXs2ZwUlKni3LmjYGYhC09CrnW445lBs@z>

Assisted-by: OpenAI Codex (GPT-6)
---
 pkgs/by-name/ab/abxbus-js/package.nix      | 2 ++
 pkgs/by-name/me/mercury-parser/package.nix | 1 +
 2 files changed, 3 insertions(+)

diff --git a/pkgs/by-name/ab/abxbus-js/package.nix b/pkgs/by-name/ab/abxbus-js/package.nix
index d3be763ef6b6..39d353f9e861 100644
--- a/pkgs/by-name/ab/abxbus-js/package.nix
+++ b/pkgs/by-name/ab/abxbus-js/package.nix
@@ -10,6 +10,8 @@
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "abxbus-js";
   version = "2.5.109";
+  __structuredAttrs = true;
+  strictDeps = true;
   src = fetchFromGitHub {
     owner = "ArchiveBox";
     repo = "abxbus";
diff --git a/pkgs/by-name/me/mercury-parser/package.nix b/pkgs/by-name/me/mercury-parser/package.nix
index fbeb3ee495bf..5f5b2c1dbae6 100644
--- a/pkgs/by-name/me/mercury-parser/package.nix
+++ b/pkgs/by-name/me/mercury-parser/package.nix
@@ -7,6 +7,7 @@
 buildNpmPackage (finalAttrs: {
   pname = "mercury-parser";
   version = "3.1.2";
+  __structuredAttrs = true;
   src = fetchFromGitHub {
     owner = "jocmp";
     repo = "mercury-parser";
