From: "James Cook" <james.cook@utoronto.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libunique: Get it to compile with gcc 4.8.
Date: Tue, 02 Jul 2013 05:24:51 +0000
Message-ID: <706.patch.9491d18ab4be@nixpkgs.nixlore.dev>
In-Reply-To: <706@nixpkgs.nixlore.dev>
References: <706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/706/commits/9491d18ab4be139aa95427dcf935833b452607e2
X-GitHub-Login: falsifian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gcc 4.8 introduces -Wunused-local-typedefs which seems to be triggered
by libunique's static assert mechanism.
---
 pkgs/development/libraries/libunique/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/libraries/libunique/default.nix b/pkgs/development/libraries/libunique/default.nix
index 603759d47c06..c67d056e000a 100644
--- a/pkgs/development/libraries/libunique/default.nix
+++ b/pkgs/development/libraries/libunique/default.nix
@@ -21,6 +21,10 @@ stdenv.mkDerivation rec {
   preBuildPhases = "preBuild";
   preBuild = ''substituteInPlace unique/dbus/Makefile --replace -Werror ""'';
 
+  # gcc 4.8 introduces a new warning, -Wunused-local-typedefs, which seems to
+  # be triggered by libunique's static assertion mechanism.
+  configureFlags = "CFLAGS=-Wno-unused-local-typedefs";
+
   doCheck = true;
 
   meta = {
