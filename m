From: "Benjamin Saunders" <benjamin.saunders@here.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] meson: add ninja to propagatedNativeBuildInputs
Date: Mon, 08 Jan 2018 23:11:19 +0000
Message-ID: <33632.patch.f0e3235b6477@nixpkgs.nixlore.dev>
In-Reply-To: <33632@nixpkgs.nixlore.dev>
References: <33632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33632/commits/f0e3235b64773cf3935663eb95db70e72a6475dd
X-GitHub-Login: Ralith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/build-managers/meson/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/build-managers/meson/default.nix b/pkgs/development/tools/build-managers/meson/default.nix
index 5db0bce21f79..128012b85562 100644
--- a/pkgs/development/tools/build-managers/meson/default.nix
+++ b/pkgs/development/tools/build-managers/meson/default.nix
@@ -1,4 +1,4 @@
-{ lib, python3Packages }:
+{ lib, python3Packages, ninja }:
 python3Packages.buildPythonApplication rec {
   version = "0.44.0";
   pname = "meson";
@@ -33,6 +33,8 @@ python3Packages.buildPythonApplication rec {
 
   setupHook = ./setup-hook.sh;
 
+  propagatedNativeBuildInputs = [ ninja ];
+
   meta = with lib; {
     homepage = http://mesonbuild.com;
     description = "SCons-like build system that use python as a front-end language and Ninja as a building backend";
