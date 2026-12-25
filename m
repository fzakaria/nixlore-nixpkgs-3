From: "sweenu" <contact@sweenu.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] n8n: 2.50.20 -> 3.6.8
Date: Fri, 25 Dec 2026 14:00:12 +0000
Message-ID: <607226.patch.e1fdfd06fc7e@nixpkgs.nixlore.dev>
In-Reply-To: <607226@nixpkgs.nixlore.dev>
References: <607226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607226/commits/e1fdfd06fc7e0283acdfc7ef8b27a59c3d5c2ffd
X-GitHub-Login: sweenu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 doc/release-notes/rl-2705.section.md | 7 +++++++
 pkgs/by-name/n8/n8n/package.nix      | 6 +++---
 2 files changed, 10 insertions(+), 3 deletions(-)

diff --git a/doc/release-notes/rl-2705.section.md b/doc/release-notes/rl-2705.section.md
index 6089ab7701dc..a58ba3616c22 100644
--- a/doc/release-notes/rl-2705.section.md
+++ b/doc/release-notes/rl-2705.section.md
@@ -94,6 +94,13 @@
 
 - `egglog` has been updated from 0.4.0 to 3.0.0, with breaking language changes. See the [upstream changelog](https://github.com/egraphs-good/egglog/blob/v3.0.0/CHANGELOG.md).
 
+- `n8n` 3 introduces breaking changes, including:
+  - Chat hub is off by default. To keep it, add `chat-hub` to `N8N_ENABLED_MODULES`.
+  - The Execute Sub-workflow node drops the "Local File" and "URL" sources.
+  - n8n enforces a Content-Security-Policy on its own pages.
+
+  See the [full list of breaking changes](https://docs.n8n.io/changelog/v30-breaking-changes).
+
 - `mautrix-gmessages` has been updated to 26.12, which now builds with goolm by default, and the `withGoolm` argument was removed.
 
 - `suitesparse` no longer builds GraphBLAS, LAGraph and Mongoose. Use `suitesparse-graphblas`, `suitesparse-lagraph` and `mongoose` instead.
diff --git a/pkgs/by-name/n8/n8n/package.nix b/pkgs/by-name/n8/n8n/package.nix
index a5b0b8d2805a..3132d9d60c6a 100644
--- a/pkgs/by-name/n8/n8n/package.nix
+++ b/pkgs/by-name/n8/n8n/package.nix
@@ -41,20 +41,20 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "n8n";
-  version = "2.50.20";
+  version = "3.6.8";
 
   src = fetchFromGitHub {
     owner = "n8n-io";
     repo = "n8n";
     tag = "n8n@${finalAttrs.version}";
-    hash = "sha256-6bxXZcvg17hi4WWIlIm0iI/rvHz0kkxx4SfuXKcVn8A=";
+    hash = "sha256-ksucgYrQRtiIPptofiHrQcxIdV97lhgePlxo0S+8r20=";
   };
 
   pnpmDeps = fetchPnpmDeps {
     inherit (finalAttrs) pname version src;
     inherit pnpm;
     fetcherVersion = 5;
-    hash = "sha256-gGRgGwYWcrKzbmXaXxbnr0O6U4+hSBDfstDqOHa5EgQ=";
+    hash = "sha256-0flYncbBhhSotn/EBM28Ys0TAIbAImN1rGYfTsyR5Xw=";
   };
 
   nativeBuildInputs = [
