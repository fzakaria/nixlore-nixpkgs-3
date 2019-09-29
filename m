From: "Joe Gomain Hoyes" <gomain@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cypress 3.4.1 -> 3.5.0
Date: Sun, 29 Sep 2019 04:12:17 +0000
Message-ID: <69962.patch.cb25b6c5d486@nixpkgs.nixlore.dev>
In-Reply-To: <69962@nixpkgs.nixlore.dev>
References: <69962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69962/commits/cb25b6c5d48662c5cc18099b4890269eb190aa28
X-GitHub-Login: gomain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/web/cypress/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/web/cypress/default.nix b/pkgs/development/web/cypress/default.nix
index c496dcbe33de..f88a6ceaeb34 100644
--- a/pkgs/development/web/cypress/default.nix
+++ b/pkgs/development/web/cypress/default.nix
@@ -2,11 +2,11 @@
 
 stdenv.mkDerivation rec{
   pname = "cypress";
-  version = "3.4.1";
+  version = "3.5.0";
 
   src = fetchzip {
     url = "https://cdn.cypress.io/desktop/${version}/linux-x64/cypress.zip";
-    sha256 = "1gyl5c86gr5sv6z5rkg0afdxqrmsxmyrimm1p5q6jlrlyzki1bfs";
+    sha256 = "1w1nqa0j3bzjr000d4jlr34d1asdc1fv81pq831s3wl55hyqbij6";
   };
 
   # don't remove runtime deps
@@ -28,7 +28,7 @@ stdenv.mkDerivation rec{
     # Let's create the file binary_state ourselves to make the npm package happy on initial verification.
     # Cypress now verifies version by reading bin/resources/app/package.json
     mkdir -p $out/bin/resources/app
-    echo '{"version":"3.4.1"}' > $out/bin/resources/app/package.json
+    printf '{"version":"%b"}' $version > $out/bin/resources/app/package.json
     # Cypress now looks for binary_state.json in bin
     echo '{"verified": true}' > $out/bin/binary_state.json
     ln -s $out/opt/cypress/Cypress $out/bin/Cypress
