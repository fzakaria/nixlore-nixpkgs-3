From: "Juan Ibiapina" <juanibiapina@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] but: 0.22.3 -> 0.23.7
Date: Wed, 16 Dec 2026 17:01:54 +0000
Message-ID: <603275.patch.7abb0ac7e3c8@nixpkgs.nixlore.dev>
In-Reply-To: <603275@nixpkgs.nixlore.dev>
References: <603275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603275/commits/7abb0ac7e3c8c604050fa352bb7aa4edb4a03436
X-GitHub-Login: juanibiapina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bu/but/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/bu/but/package.nix b/pkgs/by-name/bu/but/package.nix
index f0d8a32e0d87..d860e89f77de 100644
--- a/pkgs/by-name/bu/but/package.nix
+++ b/pkgs/by-name/bu/but/package.nix
@@ -17,15 +17,15 @@
 rustPlatform.buildRustPackage (finalAttrs: {
   __structuredAttrs = true;
   pname = "but";
-  version = "0.22.3";
+  version = "0.23.7";
   src = fetchFromGitHub {
     owner = "gitbutlerapp";
     repo = "gitbutler";
     tag = "release/${finalAttrs.version}";
-    hash = "sha256-nW3yCbpbIhawLQVV+DptzGYiFBSKcyAP89NtDWHJM+0=";
+    hash = "sha256-2q7OBZmk7/R+uZ96k6PYIn3F1SyzN61D7/6p+LjYFbA=";
   };
 
-  cargoHash = "sha256-XRc2yok9K7f/vRAqgO78JUq/U36XSiUeOINupfOOSjw=";
+  cargoHash = "sha256-8IJvzWCqHdP1DFCs0Uo5sjSjHn8Nfhd2j91dxcrljNk=";
 
   nativeBuildInputs = [
     pkg-config
@@ -77,6 +77,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
     # (#[cfg(debug_assertions)] in but-api/src/open/program.rs), while nixpkgs
     # runs the test suite with --profile release (matching what ships).
     "command::open::"
+    # Expects the skill stub to carry `version: dev`, which only unversioned
+    # builds write; this package sets VERSION, so the stub carries the release.
+    "command::skill::serve::skill_check_update_keeps_a_stale_stub_a_stub"
   ];
   passthru.updateScript = nix-update-script {
     extraArgs = [
