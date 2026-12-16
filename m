From: "Juan Ibiapina" <juanibiapina@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] but: 0.22.3 -> 0.23.5
Date: Wed, 16 Dec 2026 17:01:54 +0000
Message-ID: <603275.patch.4339c5f2830a@nixpkgs.nixlore.dev>
In-Reply-To: <603275@nixpkgs.nixlore.dev>
References: <603275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603275/commits/4339c5f2830a931d1e7c3e2b8dedc0ee628fe67c
X-GitHub-Login: juanibiapina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/gitbutlerapp/gitbutler/compare/release/0.22.3...release/0.23.5

Changelog: https://github.com/gitbutlerapp/gitbutler/releases/tag/release/0.23.5

Skip a new test that expects an unversioned build.

Assisted-by: pi (Claude Opus 5.5)
---
 pkgs/by-name/bu/but/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/bu/but/package.nix b/pkgs/by-name/bu/but/package.nix
index c676cc889976..d7555e6f521b 100644
--- a/pkgs/by-name/bu/but/package.nix
+++ b/pkgs/by-name/bu/but/package.nix
@@ -17,15 +17,15 @@
 rustPlatform.buildRustPackage (finalAttrs: {
   __structuredAttrs = true;
   pname = "but";
-  version = "0.22.3";
+  version = "0.23.5";
   src = fetchFromGitHub {
     owner = "gitbutlerapp";
     repo = "gitbutler";
     tag = "release/${finalAttrs.version}";
-    hash = "sha256-nW3yCbpbIhawLQVV+DptzGYiFBSKcyAP89NtDWHJM+0=";
+    hash = "sha256-xqSdMwsAzWNiSQOkCHeq9AMnBrdjBzaddwxKeonawBQ=";
   };
 
-  cargoHash = "sha256-XRc2yok9K7f/vRAqgO78JUq/U36XSiUeOINupfOOSjw=";
+  cargoHash = "sha256-mFpY/OI8ycJ2hzFcFU4VZOuzi6i1rGXROshAyrXs2dI=";
 
   nativeBuildInputs = [
     pkg-config
@@ -78,6 +78,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
     # (#[cfg(debug_assertions)] in but-api/src/open/program.rs), while nixpkgs
     # runs the test suite with --profile release (matching what ships).
     "command::open::"
+    # Expects the skill stub to carry `version: dev`, which only unversioned
+    # builds write; this package sets VERSION, so the stub carries the release.
+    "command::skill::serve::skill_check_update_keeps_a_stale_stub_a_stub"
   ];
   passthru.updateScript = nix-update-script {
     extraArgs = [
