From: "whispers" <vcs@whispers.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] lixPackageSets.*.nix-eval-jobs: remove trivial conditionals
Date: Tue, 15 Dec 2026 22:23:42 +0000
Message-ID: <602979.patch.ced85e1fb558@nixpkgs.nixlore.dev>
In-Reply-To: <602979@nixpkgs.nixlore.dev>
References: <602979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602979/commits/ced85e1fb5580cea599663387db2843d3236c3ec
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261215222342.YTGHS3Iy0BAu-QPWAKtyvXiJc6mXE4T1r_s2arfVKtw@z>

---
 .../package-management/lix/common-nix-eval-jobs.nix  | 12 ++----------
 1 file changed, 2 insertions(+), 10 deletions(-)

diff --git a/pkgs/tools/package-management/lix/common-nix-eval-jobs.nix b/pkgs/tools/package-management/lix/common-nix-eval-jobs.nix
index b43526bcc264..50d156d4e5fe 100644
--- a/pkgs/tools/package-management/lix/common-nix-eval-jobs.nix
+++ b/pkgs/tools/package-management/lix/common-nix-eval-jobs.nix
@@ -24,13 +24,11 @@ stdenv.mkDerivation {
   pname = "nix-eval-jobs";
   version = "${version}${suffix}";
   inherit src patches;
-  sourceRoot = if lib.versionAtLeast version "2.93" then "source/subprojects/nix-eval-jobs" else null;
+  sourceRoot = "source/subprojects/nix-eval-jobs";
   buildInputs = [
     nlohmann_json
     lix
     boost
-  ]
-  ++ lib.optionals (lib.versionAtLeast version "2.93") [
     capnproto
   ];
   nativeBuildInputs = [
@@ -56,15 +54,9 @@ stdenv.mkDerivation {
   meta = {
     description = "Hydra's builtin `hydra-eval-jobs` as a standalone tool";
     mainProgram = "nix-eval-jobs";
-    homepage =
-      # Starting with 2.93, `nix-eval-jobs` lives in the `lix` repository.
-      if lib.versionAtLeast version "2.93" then
-        "https://git.lix.systems/lix-project/lix/src/branch/main/subprojects/nix-eval-jobs"
-      else
-        "https://git.lix.systems/lix-project/nix-eval-jobs";
+    homepage = "https://git.lix.systems/lix-project/lix/src/branch/main/subprojects/nix-eval-jobs";
     license = lib.licenses.gpl3;
     teams = [ lib.teams.lix ];
     platforms = lib.platforms.unix;
-    broken = lib.versionOlder version "2.94" && stdenv.hostPlatform.isStatic;
   };
 }
