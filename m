From: "Pierre Roux" <pierre.roux@onera.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rocqPackages.QuickChick: 2.1.1 -> 2.2.1
Date: Mon, 21 Dec 2026 10:17:03 +0000
Message-ID: <605415.patch.44490de84ffb@nixpkgs.nixlore.dev>
In-Reply-To: <605415@nixpkgs.nixlore.dev>
References: <605415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605415/commits/44490de84ffbbe02552f9687b67e136e6c06771d
X-GitHub-Login: proux01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/rocq-modules/QuickChick/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/rocq-modules/QuickChick/default.nix b/pkgs/development/rocq-modules/QuickChick/default.nix
index 5862733207f0..44919a5007d5 100644
--- a/pkgs/development/rocq-modules/QuickChick/default.nix
+++ b/pkgs/development/rocq-modules/QuickChick/default.nix
@@ -25,6 +25,7 @@
     lib.switch
       [ coq.coq-version mathcomp-boot.version ]
       [
+        (case (lib.versions.range "9.0" "9.3") lib.pred.true "2.2.1")
         (case (lib.versions.range "8.20" "9.1") lib.pred.true "2.1.1")
         (case (lib.versions.range "8.13" "8.16") lib.pred.true "1.6.5")
         (case "8.13" lib.pred.true "1.5.0")
@@ -34,6 +35,7 @@
         (case "8.9" lib.pred.true "1.1.0")
       ]
       null;
+  release."2.2.1".hash = "sha256-X4KFCdn0btOninaz520IGFmQeO0U0SyINV7qtO9g4bI=";
   release."2.1.1".hash = "sha256-tcZFpf8joEdVCgy1oKWdaM/9q3EMsF/jT+zz+kIsix8=";
   release."2.0.4".hash = "sha256-WD8B+n8gyGctHMO+M8201Ca3Uw8zCWYsOatSNGCf0/s=";
   release."2.0.2".hash = "sha256-xxKkwDRjB8nUiXNhein1Ppn0DP5FZ13J90xUPAnQBbs=";
