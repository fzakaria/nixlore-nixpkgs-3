From: "Eelco Dolstra" <edolstra@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/39] Add flake outputs for the manuals
Date: Mon, 16 Sep 2019 13:11:22 +0000
Message-ID: <68897.patch.2ba1f3c1955d@nixpkgs.nixlore.dev>
In-Reply-To: <68897@nixpkgs.nixlore.dev>
References: <68897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68897/commits/2ba1f3c1955d0687ed3ba5608b4af6f6f579f80b
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 flake.nix | 18 ++++++++++++++----
 1 file changed, 14 insertions(+), 4 deletions(-)

diff --git a/flake.nix b/flake.nix
index 20145e4dadbd..9209a9f5e716 100644
--- a/flake.nix
+++ b/flake.nix
@@ -6,20 +6,30 @@
   description = "A collection of packages for the Nix package manager";
 
   outputs = inputs:
-    let pkgs = import ./. { system = "x86_64-linux"; }; in
+    let
+      pkgs = import ./. { system = "x86_64-linux"; };
+      jobs = import ./pkgs/top-level/release.nix {
+        nixpkgs = inputs.self;
+      };
+    in
     {
       lib = (import ./lib) // {
         nixosSystem = import ./nixos/lib/eval-config.nix;
       };
 
-      checks.tarball = (import ./pkgs/top-level/release.nix {
-        nixpkgs = inputs.self;
-      }).tarball;
+      checks.tarball = jobs.tarball;
 
       builders = {
         inherit (pkgs) stdenv fetchurl;
       };
 
+      htmlDocs = {
+        nixpkgsManual = jobs.manual;
+        nixosManual = (import ./nixos/release-small.nix {
+          nixpkgs = inputs.self;
+        }).nixos.manual.x86_64-linux;
+      };
+
       packages = {
         inherit (pkgs) hello nix fuse nlohmann_json boost firefox;
       };
