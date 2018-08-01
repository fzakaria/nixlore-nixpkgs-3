From: =?utf-8?q?L=C3=A9o_Gaspard?= <leo@gaspard.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] fixup: merge buildPhase and installPhase
Date: Wed, 01 Aug 2018 04:55:52 +0000
Message-ID: <44288.patch.fd14b4d48de0@nixpkgs.nixlore.dev>
In-Reply-To: <44288@nixpkgs.nixlore.dev>
References: <44288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44288/commits/fd14b4d48de0b7ad6b4d5beeaaf6eadb50f68d09
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/global-platform-pro/default.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/tools/global-platform-pro/default.nix b/pkgs/development/tools/global-platform-pro/default.nix
index 5848f131d73c..8bdb14c7c657 100644
--- a/pkgs/development/tools/global-platform-pro/default.nix
+++ b/pkgs/development/tools/global-platform-pro/default.nix
@@ -46,13 +46,14 @@ stdenv.mkDerivation rec {
     name = "${name}-deps";
     inherit src patches;
     nativeBuildInputs = [ jdk maven ];
-    buildPhase = ''
+    installPhase = ''
+      # Download the dependencies
       while ! mvn package "-Dmaven.repo.local=$out/.m2" -Dmaven.wagon.rto=5000; do
         echo "timeout, restart maven to continue downloading"
       done
-    '';
-    # keep only *.{pom,jar,sha1,nbm} and delete all ephemeral files with lastModified timestamps inside
-    installPhase = ''
+
+      # And keep only *.{pom,jar,sha1,nbm} and delete all ephemeral files
+      # with lastModified timestamps inside
       find "$out/.m2" -type f \
         -regex '.+\(\.lastUpdated\|resolver-status\.properties\|_remote\.repositories\)' \
         -delete
