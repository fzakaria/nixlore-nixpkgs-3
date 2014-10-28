From: "Jaka Hudoklin" <jakahudoklin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] libevent: optional static builds
Date: Tue, 28 Oct 2014 14:19:20 +0000
Message-ID: <4699.patch.c54f7b2fd281@nixpkgs.nixlore.dev>
In-Reply-To: <4699@nixpkgs.nixlore.dev>
References: <4699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4699/commits/c54f7b2fd281b4c443fbcc39998e94b755369f0e
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libevent/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/libevent/default.nix b/pkgs/development/libraries/libevent/default.nix
index 57cf17383420..09d650a520f9 100644
--- a/pkgs/development/libraries/libevent/default.nix
+++ b/pkgs/development/libraries/libevent/default.nix
@@ -1,4 +1,6 @@
-{ stdenv, fetchurl, python }:
+{ stdenv, fetchurl, python, static ? false }:
+
+with stdenv.lib;
 
 let version = "2.0.21"; in
 stdenv.mkDerivation {
@@ -14,6 +16,8 @@ stdenv.mkDerivation {
       --replace "/usr/bin/env python2" "${python}/bin/python"
   '';
 
+  configureFlags = optionals static [ "--enable-static" ];
+
   meta = {
     description = "Event notification library";
 
