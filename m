From: "Brian McKenna" <brian@brianmckenna.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fix Hydra build of EventStore
Date: Sun, 10 May 2015 18:48:18 +0000
Message-ID: <7796.patch.6305e506b307@nixpkgs.nixlore.dev>
In-Reply-To: <7796@nixpkgs.nixlore.dev>
References: <7796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7796/commits/6305e506b307fccca6ab15331825e0abb8433b44
X-GitHub-Login: puffnfresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Need to patch the build.sh shebang to make it pure.
---
 pkgs/servers/nosql/eventstore/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/nosql/eventstore/default.nix b/pkgs/servers/nosql/eventstore/default.nix
index e13d99c104d4..fd83ba889b96 100644
--- a/pkgs/servers/nosql/eventstore/default.nix
+++ b/pkgs/servers/nosql/eventstore/default.nix
@@ -26,6 +26,7 @@ stdenv.mkDerivation rec {
     ln -s ${icu}/lib/libicui18n.so src/libs/libicui18n.so
     ln -s ${icu}/lib/libicuuc.so src/libs/libicuuc.so
 
+    patchShebangs build.sh
     ./build.sh js1
     ./build.sh quick ${version}
   '';
