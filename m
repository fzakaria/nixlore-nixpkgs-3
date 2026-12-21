From: "Pierre Roux" <pierre.roux@onera.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] rocqPackages.simpl-io: compiles on Rocq 9.3
Date: Mon, 21 Dec 2026 10:17:02 +0000
Message-ID: <605415.patch.1b520c7859f9@nixpkgs.nixlore.dev>
In-Reply-To: <605415@nixpkgs.nixlore.dev>
References: <605415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605415/commits/1b520c7859f905cd60b08c9e7899dac7ba960d91
X-GitHub-Login: proux01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/rocq-modules/simple-io/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/rocq-modules/simple-io/default.nix b/pkgs/development/rocq-modules/simple-io/default.nix
index ce28fd57fbc6..e3f1813ceff8 100644
--- a/pkgs/development/rocq-modules/simple-io/default.nix
+++ b/pkgs/development/rocq-modules/simple-io/default.nix
@@ -12,10 +12,9 @@
   (lib.optionalAttrs (coq.coq-version == "8.20") { dune = dune.override { version = "3.21.1"; }; })
   {
     useCoq = true;
-    namePrefix = [ "coq" ];
     pname = "simple-io";
     owner = "Lysxia";
-    repo = "coq-simple-io";
+    repo = "rocq-simple-io";
     inherit version;
     defaultVersion =
       let
@@ -23,7 +22,7 @@
       in
       with lib.versions;
       lib.switch coq.coq-version [
-        (case (range "9.2" "9.2") "1.12.0")
+        (case (range "9.2" "9.3") "1.12.0")
         (case (range "8.20" "9.1") "1.11.0")
         (case (range "8.11" "8.16") "1.8.0")
         (case (range "8.10" "8.13") "1.3.0")
