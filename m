From: "Jaka Hudoklin" <jakahudoklin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/25] cgminer: add cgminera-api command line util to build
Date: Fri, 05 Apr 2013 18:24:36 +0000
Message-ID: <450.patch.02a7502d4e01@nixpkgs.nixlore.dev>
In-Reply-To: <450@nixpkgs.nixlore.dev>
References: <450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450/commits/02a7502d4e010b2ff6f52e04f257d97fd2f729bb
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/cgminer/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/applications/misc/cgminer/default.nix b/pkgs/applications/misc/cgminer/default.nix
index 3c22f61cdc9b..8eafe55e4040 100644
--- a/pkgs/applications/misc/cgminer/default.nix
+++ b/pkgs/applications/misc/cgminer/default.nix
@@ -20,6 +20,15 @@ stdenv.mkDerivation rec {
     ln -s ${amdadlsdk}/include/* ADL_SDK/
   '';
 
+  postBuild = ''
+    gcc api-example.c -I compat/jansson -o cgminer-api
+  '';
+
+  postInstall = ''
+    cp cgminer-api $out/bin/
+    chmod 444 $out/bin/*.cl
+  '';
+
   meta = {
     description = "CPU/GPU miner in c for bitcoin";
     longDescription= ''
