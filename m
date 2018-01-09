From: "John Ericson" <John.Ericson@Obsidian.Systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stdenv: Fix doCheck and doInstallCheck logic
Date: Tue, 09 Jan 2018 21:24:04 +0000
Message-ID: <33670.patch.567feb3a548c@nixpkgs.nixlore.dev>
In-Reply-To: <33670@nixpkgs.nixlore.dev>
References: <33670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33670/commits/567feb3a548c8185590c9bff6aa7200246f6af98
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's host != build, not host != target
---
 pkgs/stdenv/generic/make-derivation.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
index 3ffa7cfe35fc..396ed553999d 100644
--- a/pkgs/stdenv/generic/make-derivation.nix
+++ b/pkgs/stdenv/generic/make-derivation.nix
@@ -191,10 +191,10 @@ rec {
           outputs = outputs';
         } // lib.optionalAttrs (attrs ? doCheck) {
           # TODO(@Ericson2314): Make unconditional / resolve #33599
-          doCheck = doCheck && (stdenv.hostPlatform == stdenv.targetPlatform);
+          doCheck = doCheck && (stdenv.hostPlatform == stdenv.buildPlatform);
         } // lib.optionalAttrs (attrs ? doInstallCheck) {
           # TODO(@Ericson2314): Make unconditional / resolve #33599
-          doInstallCheck = doInstallCheck && (stdenv.hostPlatform == stdenv.targetPlatform);
+          doInstallCheck = doInstallCheck && (stdenv.hostPlatform == stdenv.buildPlatform);
         });
 
       # The meta attribute is passed in the resulting attribute set,
