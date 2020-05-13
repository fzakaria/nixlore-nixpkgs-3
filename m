From: "Cyril Cohen" <CohenCyril@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] coqPackages.hierarchy-builder: 0.9.0 -> 0.9.1
Date: Wed, 13 May 2020 01:37:18 +0000
Message-ID: <87711.patch.39d436be31ab@nixpkgs.nixlore.dev>
In-Reply-To: <87711@nixpkgs.nixlore.dev>
References: <87711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87711/commits/39d436be31abd12f7820094268d34fc1cd1ffb57
X-GitHub-Login: CohenCyril
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/coq-modules/hierarchy-builder/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/coq-modules/hierarchy-builder/default.nix b/pkgs/development/coq-modules/hierarchy-builder/default.nix
index 78cf6304e5b7..ed14217d4f35 100644
--- a/pkgs/development/coq-modules/hierarchy-builder/default.nix
+++ b/pkgs/development/coq-modules/hierarchy-builder/default.nix
@@ -2,14 +2,14 @@
 
 let
   versions = {
-      "0.9.1+alpha1" =  {
-        rev = "d399d644ba7845dd6648e92b81b16f8ba77d597a";
-        sha256 = "0nbrbfpzv2cx9ik9v8hnfn5nk3mknj4308sq5pp3qsh81cfqzzry";
+      "0.9.1" =  {
+        rev = "v0.9.1";
+        sha256 = "00fibahkmvisr16ffaxfrc00gcijsv9rgk4v8ibmy1jv0iyk875b";
       };
   };
   version = x: versions.${x} // {version = x;};
   params = {
-   "8.11" = version "0.9.1+alpha1";
+   "8.11" = version "0.9.1";
   };
   param = params.${coq.coq-version};
 in
