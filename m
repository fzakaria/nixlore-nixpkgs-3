From: "Tmplt" <tmplt@dragons.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 008/100] gdb: don't propagate unwrapped gdb
Date: Sun, 01 Dec 2019 17:57:43 +0000
Message-ID: <74795.patch.6cff4ce58b28@nixpkgs.nixlore.dev>
In-Reply-To: <74795@nixpkgs.nixlore.dev>
References: <74795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74795/commits/6cff4ce58b28af76e69fd2b4e0fd194207fe70ee
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/gdb/wrapper.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/tools/misc/gdb/wrapper.nix b/pkgs/development/tools/misc/gdb/wrapper.nix
index 7eccba747479..2313b0b897a8 100644
--- a/pkgs/development/tools/misc/gdb/wrapper.nix
+++ b/pkgs/development/tools/misc/gdb/wrapper.nix
@@ -5,8 +5,7 @@ let
 in
   stdenv.mkDerivation {
     name = gdb.name;
-    buildInputs = [ makeWrapper ];
-    propagatedBuildInputs = [ gdb ];
+    nativeBuildInputs = [ makeWrapper ];
     propagatedUserEnvPkgs = [ gdb ];
     phases = "installPhase fixupPhase";
 
