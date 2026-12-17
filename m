From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_2/3]_rocqPackages.ITree:_5.2.1_=E2=86=92_5.2.2?=
Date: Thu, 17 Dec 2026 09:43:56 +0000
Message-ID: <603609.patch.1cf6f0cc4fd0@nixpkgs.nixlore.dev>
In-Reply-To: <603609@nixpkgs.nixlore.dev>
References: <603609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603609/commits/1cf6f0cc4fd00bbf263df78bbdc4a26d542b14f1
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 283e2299af962ab27bb6c9644494405e1631137e)
---
 pkgs/development/rocq-modules/ITree/default.nix  | 3 ++-
 pkgs/development/rocq-modules/jasmin/default.nix | 1 +
 2 files changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/rocq-modules/ITree/default.nix b/pkgs/development/rocq-modules/ITree/default.nix
index 12c1eb23d988..30937bd60ca5 100644
--- a/pkgs/development/rocq-modules/ITree/default.nix
+++ b/pkgs/development/rocq-modules/ITree/default.nix
@@ -18,10 +18,11 @@ mkRocqDerivation {
     in
     with lib.versions;
     lib.switch rocq-core.rocq-version [
-      (case (range "8.14" "9.2") "5.2.1")
+      (case (range "8.14" "9.3") "5.2.2")
       (case (isEq "8.13") "5.2.0+20241009")
       (case (range "8.10" "8.16") "4.0.0")
     ] null;
+  release."5.2.2".hash = "sha256-NAOXjIxiwhvFxVlsuRX9tj2P4MH4VbJ9umgyRRrT7rM=";
   release."5.2.1".hash = "sha256-3ExKHXIA8EnzAPzSbdB9FTN2OcLCVS5WtmrHOiN9UiQ=";
   release."5.2.0+20241009".hash = "sha256-eg47YgnIonCq7XOUgh9uzoKsuFCvsOSTZhgFLNNcPD0=";
   release."5.2.0+20241009".rev = "abd1c7d3935cf03f02bf90e028e6cd3d3dce7713";
diff --git a/pkgs/development/rocq-modules/jasmin/default.nix b/pkgs/development/rocq-modules/jasmin/default.nix
index e0675683dbc0..3fc97d298c49 100644
--- a/pkgs/development/rocq-modules/jasmin/default.nix
+++ b/pkgs/development/rocq-modules/jasmin/default.nix
@@ -20,6 +20,7 @@
     in
     with lib.versions;
     lib.switch coq.coq-version [
+      (case (isEq "9.3") "2026.09.0")
       (case (range "9.0" "9.1") "2026.09.0")
       (case (range "8.20" "9.1") "2026.03.4")
       (case (isEq "8.19") "2025.02.2")
