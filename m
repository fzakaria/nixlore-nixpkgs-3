From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.evtx: 0.17.0 -> 0.18.0
Date: Sat, 19 Dec 2026 07:23:14 +0000
Message-ID: <604555.patch.8ff6160a1725@nixpkgs.nixlore.dev>
In-Reply-To: <604555@nixpkgs.nixlore.dev>
References: <604555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604555/commits/8ff6160a1725efe8c5961de6e3311fa87406cd89
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/evtx/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/evtx/default.nix b/pkgs/development/python-modules/evtx/default.nix
index 79b23233f8d1..e448a12ab8d7 100644
--- a/pkgs/development/python-modules/evtx/default.nix
+++ b/pkgs/development/python-modules/evtx/default.nix
@@ -10,19 +10,19 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "evtx";
-  version = "0.17.0";
+  version = "0.18.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "omerbenamram";
     repo = "pyevtx-rs";
     tag = finalAttrs.version;
-    hash = "sha256-I6lPD6D7bPLaqAf85ZFQM709r7Fp3ZZW1yJb5XSk7vY=";
+    hash = "sha256-MgDD3+54V78PVfMeJn0GC37hXQrwlA63eqPXtO07yUY=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-k74shHBR+hO05lguxpwS8p+20+x41yxrCjRL815Erwc=";
+    hash = "sha256-Rhshj7GkWalrsSNByjTovcNQk6DJx7hxEsFFAijDEnE=";
   };
 
   nativeBuildInputs = with rustPlatform; [
