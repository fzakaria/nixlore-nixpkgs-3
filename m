From: "Sebastian Walz" <sivizius@sivizius.eu>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_2/4]_nixos/nano:_nano2_=E2=86=92_nano?=
Date: Thu, 07 May 2020 14:04:18 +0000
Message-ID: <87192.patch.8af659e61d91@nixpkgs.nixlore.dev>
In-Reply-To: <87192@nixpkgs.nixlore.dev>
References: <87192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87192/commits/8af659e61d91d36b128edd95c8349881eed92928
X-GitHub-Login: sivizius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nano2 was used while testing, but it should be nano.
---
 nixos/modules/programs/nano.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/programs/nano.nix b/nixos/modules/programs/nano.nix
index 9476d5e03123..7c621bf606a2 100644
--- a/nixos/modules/programs/nano.nix
+++ b/nixos/modules/programs/nano.nix
@@ -1,6 +1,6 @@
 { config, lib, pkgs, ... }:
 let
-  cfg = config.programs.nano2;
+  cfg = config.programs.nano;
   colourType = lib.types.submodule {
     options = {
       bg = lib.mkOption {
@@ -70,7 +70,7 @@ in
 {
   ###### interface
   options = {
-    programs.nano2 = {
+    programs.nano = {
       enable = lib.mkEnableOption "configuration of nano by creating /etc/nanorc";
 
       afterEnds = lib.mkOption {
