From: "Robin Gloster" <mail@glob.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nodejs: add headers output
Date: Tue, 13 Mar 2018 16:14:07 +0000
Message-ID: <36910.patch.2abfbcbfc612@nixpkgs.nixlore.dev>
In-Reply-To: <36910@nixpkgs.nixlore.dev>
References: <36910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36910/commits/2abfbcbfc612557ece7015ce9cd1f76e1c170b0f
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/web/nodejs/nodejs.nix | 13 +++++++++++--
 pkgs/development/web/nodejs/v6.nix     |  1 +
 pkgs/development/web/nodejs/v8.nix     |  1 +
 pkgs/development/web/nodejs/v9.nix     |  1 +
 4 files changed, 14 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/web/nodejs/nodejs.nix b/pkgs/development/web/nodejs/nodejs.nix
index 3f0ab5ff5067..62c96709e8bc 100644
--- a/pkgs/development/web/nodejs/nodejs.nix
+++ b/pkgs/development/web/nodejs/nodejs.nix
@@ -8,13 +8,16 @@
 
 with stdenv.lib;
 
-{ enableNpm ? true, version, sha256, patches } @args:
+{ enableNpm ? true, version, sha256, headersSha256, patches } @args:
 
 let
 
   inherit (darwin.apple_sdk.frameworks) CoreServices ApplicationServices;
 
-
+  headers = fetchurl {
+    url = "https://nodejs.org/download/release/v${version}/node-v${version}-headers.tar.gz";
+    sha256 = headersSha256;
+  };
 
   baseName = if enableNpm then "nodejs" else "nodejs-slim";
 
@@ -54,6 +57,10 @@ in
 
     configureFlags = sharedConfigureFlags ++ [ "--without-dtrace" ] ++ extraConfigFlags;
 
+    outputs = [ "out" "headers" ];
+    setOutputFlags = false;
+    moveToDev = false;
+
     dontDisableStatic = true;
 
     enableParallelBuilding = true;
@@ -87,6 +94,8 @@ in
 
       # install the missing headers for node-gyp
       cp -r ${concatStringsSep " " copyLibHeaders} $out/include/node
+
+      cp ${headers} $headers
     '';
 
     passthru.updateScript = import ./update.nix {
diff --git a/pkgs/development/web/nodejs/v6.nix b/pkgs/development/web/nodejs/v6.nix
index 491c0674a702..8a1f0e9d9275 100644
--- a/pkgs/development/web/nodejs/v6.nix
+++ b/pkgs/development/web/nodejs/v6.nix
@@ -7,5 +7,6 @@ in
     inherit enableNpm;
     version = "6.13.0";
     sha256 = "012dpfqxsrmd3xc4dmq0mik1kab4czf56s8wm2jvm7xjqvi6y5mp";
+    headersSha256 = "0lmmy1gz3xkisp5i3yqxc1z1sj57qp08g6jwcp9if65gr8xjcnqw";
     patches = lib.optionals stdenv.isDarwin [ ./no-xcode.patch ./no-xcodebuild.patch ];
   }
diff --git a/pkgs/development/web/nodejs/v8.nix b/pkgs/development/web/nodejs/v8.nix
index 662999225bfb..e3c315c8c6f5 100644
--- a/pkgs/development/web/nodejs/v8.nix
+++ b/pkgs/development/web/nodejs/v8.nix
@@ -7,5 +7,6 @@ in
     inherit enableNpm;
     version = "8.9.4";
     sha256 = "0vy8rlg58kg75j4sw3xadmbrwxfa56iaykmjl18g9a8wkjfdxp3c";
+    headersSha256 = "1993kcghzr56zmw5sdj8wr8c42mna25806bcjknfxnh62zl4hwpg";
     patches = lib.optionals stdenv.isDarwin [ ./no-xcode-v7.patch ./no-xcodebuild.patch ];
   }
diff --git a/pkgs/development/web/nodejs/v9.nix b/pkgs/development/web/nodejs/v9.nix
index f17c5f6d26c9..a33516d99ba8 100644
--- a/pkgs/development/web/nodejs/v9.nix
+++ b/pkgs/development/web/nodejs/v9.nix
@@ -7,5 +7,6 @@ in
     inherit enableNpm;
     version = "9.7.1";
     sha256 = "0hlhj817s5bji2qdghxkwxjj40kwkyzgax4zyv32r5pbl6af3yh6";
+    headersSha256 = "1c8rjrbvb3g2n2cp2lcnxhy96q5bxm6prq6kh4jscn4p373gyxgi";
     patches = lib.optionals stdenv.isDarwin [ ./no-xcode-v7.patch ];
   }
