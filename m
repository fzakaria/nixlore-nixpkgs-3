From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_3/3]_rocqPackages.jasmin:_2026.09.0_=E2=86=92_2026.09.1?=
Date: Thu, 17 Dec 2026 06:21:49 +0000
Message-ID: <603524.patch.969acb44a94c@nixpkgs.nixlore.dev>
In-Reply-To: <603524@nixpkgs.nixlore.dev>
References: <603524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603524/commits/969acb44a94c3d43a978cca98fb0febf95bb3f32
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/rocq-modules/jasmin/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/rocq-modules/jasmin/default.nix b/pkgs/development/rocq-modules/jasmin/default.nix
index 3fc97d298c49..a6127d4692d3 100644
--- a/pkgs/development/rocq-modules/jasmin/default.nix
+++ b/pkgs/development/rocq-modules/jasmin/default.nix
@@ -20,14 +20,15 @@
     in
     with lib.versions;
     lib.switch coq.coq-version [
-      (case (isEq "9.3") "2026.09.0")
-      (case (range "9.0" "9.1") "2026.09.0")
+      (case (isEq "9.3") "2026.09.1")
+      (case (range "9.0" "9.1") "2026.09.1")
       (case (range "8.20" "9.1") "2026.03.4")
       (case (isEq "8.19") "2025.02.2")
       (case (isEq "8.18") "2024.07.4")
     ] null;
   releaseRev = v: "v${v}";
 
+  release."2026.09.1".hash = "sha256-2JU26l9S2ifNv6vIyYmc2Tuslp4ka0gTFYu7QyLSX0A=";
   release."2026.09.0".hash = "sha256-PPhfiNIp2S8kTFL/xJHOZfNrCkG6FcrYSRmcglluQtw=";
   release."2026.03.4".hash = "sha256-fR3FRl2+N2XEnhplk9GnSP4LfTHZKk22O9w9slS3xe4=";
   release."2026.03.3".hash = "sha256-LY3683WHT0A3pXpszGAl8tkc7fCy5RufuPBVedBk298=";
