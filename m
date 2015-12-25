From: "Yann Hodique" <hodiquey@vmware.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mesa: add download url
Date: Fri, 25 Dec 2015 00:37:08 +0000
Message-ID: <11942.patch.ae6bdb7add3a@nixpkgs.nixlore.dev>
In-Reply-To: <11942@nixpkgs.nixlore.dev>
References: <11942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11942/commits/ae6bdb7add3a0d79b6291ce3552c11d8cb6f8ba6
X-GitHub-Login: sigma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/mesa/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/mesa/default.nix b/pkgs/development/libraries/mesa/default.nix
index 11fafc8f0381..e2a53a9b6638 100644
--- a/pkgs/development/libraries/mesa/default.nix
+++ b/pkgs/development/libraries/mesa/default.nix
@@ -26,7 +26,7 @@ let
   # this is the default search path for DRI drivers
   driverLink = "/run/opengl-driver" + stdenv.lib.optionalString stdenv.isi686 "-32";
 in
-with { inherit (stdenv.lib) optional optionals optionalString; };
+with { inherit (stdenv.lib) optional optionals optionalString splitString; };
 
 stdenv.mkDerivation {
   name = "mesa-noglu-${version}";
@@ -35,6 +35,7 @@ stdenv.mkDerivation {
     urls = [
       "https://launchpad.net/mesa/trunk/${version}/+download/mesa-${version}.tar.xz"
       "ftp://ftp.freedesktop.org/pub/mesa/${version}/mesa-${version}.tar.xz"
+      ''ftp://ftp.freedesktop.org/pub/mesa/older-versions/${builtins.head (splitString "." version)}.x/${version}/mesa-${version}.tar.xz''
     ];
     sha256 = "9c255a2a6695fcc6ef4a279e1df0aeaf417dc142f39ee59dfb533d80494bb67a";
   };
