From: "Eelco Dolstra" <edolstra@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/39] Update flake interface
Date: Mon, 16 Sep 2019 13:11:23 +0000
Message-ID: <68897.patch.63bcbc19cd4a@nixpkgs.nixlore.dev>
In-Reply-To: <68897@nixpkgs.nixlore.dev>
References: <68897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68897/commits/63bcbc19cd4a36f439e4b7235bc2a6358cd5d278
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 flake.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/flake.nix b/flake.nix
index 9209a9f5e716..15dd412fdeca 100644
--- a/flake.nix
+++ b/flake.nix
@@ -1,15 +1,15 @@
 {
   name = "nixpkgs";
 
-  epoch = 201906;
+  epoch = 201909;
 
   description = "A collection of packages for the Nix package manager";
 
-  outputs = inputs:
+  outputs = { self }:
     let
       pkgs = import ./. { system = "x86_64-linux"; };
       jobs = import ./pkgs/top-level/release.nix {
-        nixpkgs = inputs.self;
+        nixpkgs = self;
       };
     in
     {
@@ -26,7 +26,7 @@
       htmlDocs = {
         nixpkgsManual = jobs.manual;
         nixosManual = (import ./nixos/release-small.nix {
-          nixpkgs = inputs.self;
+          nixpkgs = self;
         }).nixos.manual.x86_64-linux;
       };
 
