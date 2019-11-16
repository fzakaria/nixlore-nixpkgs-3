From: =?utf-8?q?Milan_P=C3=A4ssler?= <mil@nyantec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bird: compile with libssh for rpki support
Date: Sat, 16 Nov 2019 23:49:17 +0000
Message-ID: <73525.patch.b4f506f2278b@nixpkgs.nixlore.dev>
In-Reply-To: <73525@nixpkgs.nixlore.dev>
References: <73525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73525/commits/b4f506f2278b6f55849467864d47987936c9b143
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/bird/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/bird/default.nix b/pkgs/servers/bird/default.nix
index 7ac7bc8e918e..2cc27eda1d4d 100644
--- a/pkgs/servers/bird/default.nix
+++ b/pkgs/servers/bird/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchurl, fetchpatch, flex, bison, readline }:
+{ lib, stdenv, fetchurl, fetchpatch, flex, bison, readline, libssh }:
 
 with lib;
 
@@ -15,7 +15,7 @@ let
       };
 
       nativeBuildInputs = [ flex bison ];
-      buildInputs = [ readline ];
+      buildInputs = [ readline libssh ];
 
       patches = [
         (./. + "/dont-create-sysconfdir-${builtins.substring 0 1 version}.patch")
