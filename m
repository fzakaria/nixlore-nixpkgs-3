From: "Eelco Dolstra" <edolstra@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/39] flake.nix: provides -> outputs
Date: Mon, 16 Sep 2019 13:11:19 +0000
Message-ID: <68897.patch.b70a4436c617@nixpkgs.nixlore.dev>
In-Reply-To: <68897@nixpkgs.nixlore.dev>
References: <68897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68897/commits/b70a4436c617de1576c56b85c8338b5b51c18994
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 flake.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/flake.nix b/flake.nix
index b4b126c9be03..002999fdf4cd 100644
--- a/flake.nix
+++ b/flake.nix
@@ -5,7 +5,7 @@
 
   description = "A collection of packages for the Nix package manager";
 
-  provides = flakes:
+  outputs = inputs:
     let pkgs = import ./. { system = "x86_64-linux"; }; in
     {
       lib = (import ./lib) // {
@@ -13,7 +13,7 @@
       };
 
       checks.tarball = (import ./pkgs/top-level/release.nix {
-        nixpkgs = flakes.self;
+        nixpkgs = inputs.self;
       }).tarball;
 
       builders = {
