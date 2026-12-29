From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/18] bitwarden-directory-connector{,-cli}: enable tests
Date: Tue, 29 Dec 2026 22:17:28 +0000
Message-ID: <609168.patch.4db1dba0f636@nixpkgs.nixlore.dev>
In-Reply-To: <609168@nixpkgs.nixlore.dev>
References: <609168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609168/commits/4db1dba0f6365249cb01ffc34012357ea85f9ad1
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 .../by-name/bi/bitwarden-directory-connector/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/bi/bitwarden-directory-connector/package.nix b/pkgs/by-name/bi/bitwarden-directory-connector/package.nix
index 462323670a69..7bcf42f80fad 100644
--- a/pkgs/by-name/bi/bitwarden-directory-connector/package.nix
+++ b/pkgs/by-name/bi/bitwarden-directory-connector/package.nix
@@ -74,6 +74,15 @@ buildNpmPackage (finalAttrs: {
     npm run copy:native:build-cli
   '';
 
+  doCheck = true;
+  checkPhase = ''
+    runHook preCheck
+
+    npm run test
+
+    runHook postCheck
+  '';
+
   installPhase =
     if cli then
       ''
