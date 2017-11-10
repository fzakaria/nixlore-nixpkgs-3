From: "Joerg Thalheim" <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] gitAndTools.git-secret: man page in correct directory
Date: Fri, 10 Nov 2017 16:10:04 +0000
Message-ID: <31486.patch.92ce76ed4ee3@nixpkgs.nixlore.dev>
In-Reply-To: <31486@nixpkgs.nixlore.dev>
References: <31486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31486/commits/92ce76ed4ee316173411f8b922cd7a542d2cc0e9
X-GitHub-Login: lo1tuma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../git-and-tools/git-secret/default.nix                  | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/version-management/git-and-tools/git-secret/default.nix b/pkgs/applications/version-management/git-and-tools/git-secret/default.nix
index d65fd0e58fd4..3f64d9d86bb6 100644
--- a/pkgs/applications/version-management/git-and-tools/git-secret/default.nix
+++ b/pkgs/applications/version-management/git-and-tools/git-secret/default.nix
@@ -17,17 +17,17 @@ in stdenv.mkDerivation {
   buildInputs = [ makeWrapper ];
 
   installPhase = ''
-    mkdir -p $out/bin
-    cp git-secret $out/bin
+    install -D git-secret $out/bin/git-secret
 
     wrapProgram $out/bin/git-secret \
       --prefix PATH : "${lib.makeBinPath [ git gnupg ]}"
 
-    cp -R man $out/
+    mkdir $out/share
+    cp -r man $out/share
   '';
 
   meta = {
-    description = "A bash-tool to store your private data inside a git repository.";
+    description = "A bash-tool to store your private data inside a git repository";
     homepage = http://git-secret.io;
     license = stdenv.lib.licenses.mit;
     maintainers = [ stdenv.lib.maintainers.lo1tuma ];
