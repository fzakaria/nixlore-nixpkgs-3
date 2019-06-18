From: "Pepe" <pepe@pepegar.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bloop: 1.2.5 -> 1.3.2
Date: Tue, 18 Jun 2019 14:38:05 +0000
Message-ID: <63445.patch.9b5c75804dbe@nixpkgs.nixlore.dev>
In-Reply-To: <63445@nixpkgs.nixlore.dev>
References: <63445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63445/commits/9b5c75804dbe6ec58df6974141917d8f25afeb47
X-GitHub-Login: pepegar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

upgrade bloop scala build server from version 1.2.5 to 1.3.2
---
 .../development/tools/build-managers/bloop/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/tools/build-managers/bloop/default.nix b/pkgs/development/tools/build-managers/bloop/default.nix
index c20985f31dc4..aaf39ad0a60f 100644
--- a/pkgs/development/tools/build-managers/bloop/default.nix
+++ b/pkgs/development/tools/build-managers/bloop/default.nix
@@ -2,7 +2,7 @@
 
 let
   baseName = "bloop";
-  version = "1.2.5";
+  version = "1.3.2";
   deps = stdenv.mkDerivation {
     name = "${baseName}-deps-${version}";
     buildCommand = ''
@@ -16,14 +16,14 @@ let
     '';
     outputHashMode = "recursive";
     outputHashAlgo = "sha256";
-    outputHash     = "19373fyb0g7irrdzb1vsjmyv5xj84qwbcfb6lm076px7wfyn0w1c";
+    outputHash     = "1npq02npk6qiwghgr3bqd1ala1kv8hwq1qkmyffvigcq7frkz4r8";
   };
 in
 stdenv.mkDerivation rec {
   name = "${baseName}-${version}";
 
   # Fetched from https://github.com/scalacenter/bloop/releases/download/v${version}/install.py
-  nailgunCommit = "0c325237";
+  nailgunCommit = "9327a60a";
 
   buildInputs = [ jdk makeWrapper deps ];
 
@@ -31,12 +31,12 @@ stdenv.mkDerivation rec {
 
   client = fetchurl {
     url = "https://raw.githubusercontent.com/scalacenter/nailgun/${nailgunCommit}/pynailgun/ng.py";
-    sha256 = "0qjw4nsyb4cxg96jj1yv5c0ivcxvmscxxqfzll5w9p1pjb30bq0n";
+    sha256 = "6495926cda0c68ebef71ec0174de5b6700e2a3620932cd0b096dfeba62d18a7c";
   };
 
   zshCompletion = fetchurl {
     url = "https://raw.githubusercontent.com/scalacenter/bloop/v${version}/etc/zsh/_bloop";
-    sha256 = "1id6f1fgy2rk0q5aad6ffivhbxa94fallzsc04l9n0y1s2xdhqpm";
+    sha256 = "170a9031dd15ebceaee82023f947706e30f1a5c2422f29acc214ab8d102a1827";
   };
 
   installPhase = ''
