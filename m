From: "Ryan Bernstein" <ryanbernstein1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] drake-factual: fixed maintainer, license typos
Date: Mon, 27 Nov 2017 19:02:39 +0000
Message-ID: <32121.patch.ae30f28fc57e@nixpkgs.nixlore.dev>
In-Reply-To: <32121@nixpkgs.nixlore.dev>
References: <32121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32121/commits/ae30f28fc57e1d8d104142f09c1080f66a088cfd
X-GitHub-Login: rybern
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/build-managers/drake-factual/default.nix          | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/build-managers/drake-factual/default.nix b/pkgs/development/tools/build-managers/drake-factual/default.nix
index 83e714719443..13b68dbb8a0f 100644
--- a/pkgs/development/tools/build-managers/drake-factual/default.nix
+++ b/pkgs/development/tools/build-managers/drake-factual/default.nix
@@ -34,11 +34,11 @@ stdenv.mkDerivation rec {
 
   phases = [ "unpackPhase" "patchPhase" "configurePhase" "buildPhase" "checkPhase"];
 
-  meta = with stdenv; {
+  meta = with stdenv.lib; {
     description = "a simple-to-use, extensible, text-based data workflow tool that organizes command execution around data and its dependencies";
     homepage = https://github.com/Factual/drake;
-    license = licenses.epl;
-    platforms = lib.platforms.linux;
+    license = licenses.epl10;
+    platforms = platforms.linux;
     maintainers = with maintainers; [ rybern ];
   };
 }
