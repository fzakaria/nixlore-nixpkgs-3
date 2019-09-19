From: "Daniel Schaefer" <git@danielschaefer.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] sqlite-analyzer: 3.28.0 -> 3.30.0
Date: Thu, 19 Sep 2019 18:13:21 +0000
Message-ID: <69112.patch.0e574bc186ab@nixpkgs.nixlore.dev>
In-Reply-To: <69112@nixpkgs.nixlore.dev>
References: <69112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69112/commits/0e574bc186abd383c4225115e8eba4f509858eff
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/sqlite/tools.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/sqlite/tools.nix b/pkgs/development/libraries/sqlite/tools.nix
index bfaaf5c7cf22..c79f9a5a745c 100644
--- a/pkgs/development/libraries/sqlite/tools.nix
+++ b/pkgs/development/libraries/sqlite/tools.nix
@@ -4,11 +4,11 @@ let
   archiveVersion = import ./archive-version.nix stdenv.lib;
   mkTool = { pname, makeTarget, description, homepage }: stdenv.mkDerivation rec {
     inherit pname;
-    version = "3.28.0";
+    version = "3.30.0";
 
     src = assert version == sqlite.version; fetchurl {
       url = "https://sqlite.org/2019/sqlite-src-${archiveVersion version}.zip";
-      sha256 = "15v57b113bpgcshfsx5jw93szar3da94rr03i053xhl15la7jllh";
+      sha256 = "0d4i87q0f618pmrgax0mr5x7m8bywikrwjvixag3biyhgl5rx7fd";
     };
 
     nativeBuildInputs = [ unzip ];
