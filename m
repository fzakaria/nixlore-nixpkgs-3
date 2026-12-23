From: "Marie Ramlow" <marie@marie.cologne>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] step-ca: use finalAttrs
Date: Wed, 23 Dec 2026 11:36:25 +0000
Message-ID: <606371.patch.3895120828f6@nixpkgs.nixlore.dev>
In-Reply-To: <606371@nixpkgs.nixlore.dev>
References: <606371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606371/commits/3895120828f6145b77a861bf7add6d783037592a
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/step-ca/package.nix | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/st/step-ca/package.nix b/pkgs/by-name/st/step-ca/package.nix
index 791ae675f1b6..8beffb6cda41 100644
--- a/pkgs/by-name/st/step-ca/package.nix
+++ b/pkgs/by-name/st/step-ca/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch2,
   buildGoModule,
   coreutils,
   pcsclite,
@@ -12,14 +11,14 @@
   writableTmpDirAsHomeHook,
 }:
 
-buildGoModule rec {
+buildGoModule (finalAttrs: {
   pname = "step-ca";
   version = "0.30.2";
 
   src = fetchFromGitHub {
     owner = "smallstep";
     repo = "certificates";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     # Source uses git export-subst and isn't reproducible when fetching as git archive,
     # see https://github.com/smallstep/certificates/blob/6a1250131284dce4aa66c0e0e3f7a3202dd56ad0/.gitattributes.
     # Use forceFetchGit to fetch the source as git repo, as fetchGit isn't effected,
@@ -32,7 +31,7 @@ buildGoModule rec {
 
   ldflags = [
     "-w"
-    "-X main.Version=${version}"
+    "-X main.Version=${finalAttrs.version}"
   ];
 
   nativeBuildInputs = lib.optionals hsmSupport [ pkg-config ];
@@ -66,7 +65,7 @@ buildGoModule rec {
   meta = {
     description = "Private certificate authority (X.509 & SSH) & ACME server for secure automated certificate management, so you can use TLS everywhere & SSO for SSH";
     homepage = "https://smallstep.com/certificates/";
-    changelog = "https://github.com/smallstep/certificates/releases/tag/v${version}";
+    changelog = "https://github.com/smallstep/certificates/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.asl20;
     mainProgram = "step-ca";
     maintainers = with lib.maintainers; [
@@ -74,4 +73,4 @@ buildGoModule rec {
       techknowlogick
     ];
   };
-}
+})
