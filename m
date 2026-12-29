From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/23] bitwarden-directory-connector{,-cli}: enable tests
Date: Tue, 29 Dec 2026 09:56:43 +0000
Message-ID: <608865.patch.4db1dba0f636@nixpkgs.nixlore.dev>
In-Reply-To: <608865@nixpkgs.nixlore.dev>
References: <608865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608865/commits/4db1dba0f6365249cb01ffc34012357ea85f9ad1
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229095643.18MEAH6AtTBWbqdTOX6inRqJzizrlBcFBl1DZlIgUlw@z>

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
