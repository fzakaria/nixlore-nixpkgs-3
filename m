From: "Tobias Mayer" <tobim@fastmail.fm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] caf: enable checks
Date: Fri, 30 Aug 2019 14:12:46 +0000
Message-ID: <67771.patch.f5d99970d09e@nixpkgs.nixlore.dev>
In-Reply-To: <67771@nixpkgs.nixlore.dev>
References: <67771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67771/commits/f5d99970d09ed60831a997719404b8a26cd5f070
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/caf/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/libraries/caf/default.nix b/pkgs/development/libraries/caf/default.nix
index b0ca85ce69a0..ebe89985977e 100644
--- a/pkgs/development/libraries/caf/default.nix
+++ b/pkgs/development/libraries/caf/default.nix
@@ -19,6 +19,12 @@ stdenv.mkDerivation rec {
     "-DCAF_NO_EXAMPLES:BOOL=TRUE"
   ];
 
+  doCheck = true;
+  checkTarget = "test";
+  preCheck = ''
+    export LD_LIBRARY_PATH=$LD_LIBRARY_PATH:$PWD/lib
+  '';
+
   meta = with stdenv.lib; {
     description = "An open source implementation of the actor model in C++";
     homepage = http://actor-framework.org/;
