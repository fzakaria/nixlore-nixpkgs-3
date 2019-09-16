From: "Eelco Dolstra" <edolstra@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/39] flake.nix: Set system explicitly for now
Date: Mon, 16 Sep 2019 13:11:13 +0000
Message-ID: <68897.patch.123dea9b0d96@nixpkgs.nixlore.dev>
In-Reply-To: <68897@nixpkgs.nixlore.dev>
References: <68897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68897/commits/123dea9b0d96544f042428b556a76ce6ed6f18b2
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Flakes now are evaluated in pure mode, so we can't rely on
currentSystem anymore.
---
 flake.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/flake.nix b/flake.nix
index 9f5434330aa2..f007a060fd16 100644
--- a/flake.nix
+++ b/flake.nix
@@ -6,7 +6,7 @@
   description = "A collection of packages for the Nix package manager";
 
   provides = flakes:
-    let pkgs = import ./. {}; in
+    let pkgs = import ./. { system = "x86_64-linux"; }; in
     {
       lib = import ./lib;
 
