From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/24] infisical: fix missing man page and shell completions
Date: Wed, 30 Dec 2026 13:22:50 +0000
Message-ID: <609424.patch.8d205382d239@nixpkgs.nixlore.dev>
In-Reply-To: <609424@nixpkgs.nixlore.dev>
References: <609424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609424/commits/8d205382d23970745971c35a30078e1dd5d828e0
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/by-name/in/infisical/package.nix | 15 +++++++--------
 1 file changed, 7 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/in/infisical/package.nix b/pkgs/by-name/in/infisical/package.nix
index cc03d12e340a..27d8515ba8b0 100644
--- a/pkgs/by-name/in/infisical/package.nix
+++ b/pkgs/by-name/in/infisical/package.nix
@@ -58,14 +58,13 @@ stdenv.mkDerivation (finalAttrs: {
   buildPhase = "chmod +x ./infisical";
   checkPhase = "./infisical --version";
   installPhase = ''
-    mkdir -p $out/bin/ $out/share/completions/ $out/share/man/
-    cp infisical $out/bin
-    cp completions/* $out/share/completions/
-    cp manpages/* $out/share/man/
-  '';
-  postInstall = ''
-    installManPage share/man/infisical.1.gz
-    installShellCompletion share/completions/infisical.{bash,fish,zsh}
+    runHook preInstall
+
+    installBin infisical
+    installManPage manpages/infisical.1.gz
+    installShellCompletion completions/infisical.{bash,fish,zsh}
+
+    runHook postInstall
   '';
 
   passthru = {
