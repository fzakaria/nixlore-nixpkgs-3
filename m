From: "Michael Fellinger" <m.fellinger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] keybase-node-client: add missing gnupg runtime dependency
Date: Mon, 22 Sep 2014 20:53:00 +0000
Message-ID: <4214.patch.b5e7e9423834@nixpkgs.nixlore.dev>
In-Reply-To: <4214@nixpkgs.nixlore.dev>
References: <4214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4214/commits/b5e7e9423834689cfdaf55a0ffb3c78238cca870
X-GitHub-Login: manveru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/keybase-node-client/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/keybase-node-client/default.nix b/pkgs/applications/misc/keybase-node-client/default.nix
index 5bb9836f1d0f..bacd8d46fd56 100644
--- a/pkgs/applications/misc/keybase-node-client/default.nix
+++ b/pkgs/applications/misc/keybase-node-client/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, makeWrapper, callPackage, utillinux }:
+{ stdenv, fetchurl, makeWrapper, callPackage, gnupg, utillinux }:
 
 with stdenv.lib;
 
@@ -19,7 +19,7 @@ in nodePackages.buildNodePackage rec {
   })];
 
   deps = (filter (v: nixType v == "derivation") (attrValues nodePackages));
-  buildInputs = [ makeWrapper ];
+  buildInputs = [ makeWrapper gnupg ];
 
   postInstall = ''
     wrapProgram "$out/bin/keybase" --set NODE_PATH "$out/lib/node_modules/keybase/node_modules/"
