From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] linkerd: modernize derivation
Date: Mon, 25 May 2026 16:34:32 +0000
Message-ID: <524092.patch.6b87d5ca0334@nixpkgs.nixlore.dev>
In-Reply-To: <524092@nixpkgs.nixlore.dev>
References: <524092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524092/commits/6b87d5ca03340aa0e0ae25654bec0bac800bf7a4
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/linkerd/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/li/linkerd/package.nix b/pkgs/by-name/li/linkerd/package.nix
index f2cc5bd1a4a4..359ff51d52d8 100644
--- a/pkgs/by-name/li/linkerd/package.nix
+++ b/pkgs/by-name/li/linkerd/package.nix
@@ -6,7 +6,7 @@
   installShellFiles,
 }:
 
-buildGoModule rec {
+buildGoModule (finalAttrs: {
   pname = "linkerd-stable";
   version = "2.14.9";
   vendorHash = "sha256-bGl8IZppwLDS6cRO4HmflwIOhH3rOhE/9slJATe+onI=";
@@ -14,8 +14,8 @@ buildGoModule rec {
   src = fetchFromGitHub {
     owner = "linkerd";
     repo = "linkerd2";
-    rev = "stable-${version}";
-    sha256 = "135x5q0a8knckbjkag2xqcr76zy49i57zf2hlsa70iknynq33ys7";
+    tag = "stable-${finalAttrs.version}";
+    hash = "sha256-R/sxsPV2RnCUplC4f0pMxH9zMsNdPDXlmsxOpAAuvYw=";
   };
 
   subPackages = [ "cli" ];
@@ -34,7 +34,7 @@ buildGoModule rec {
   ldflags = [
     "-s"
     "-w"
-    "-X github.com/linkerd/linkerd2/pkg/version.Version=${src.rev}"
+    "-X github.com/linkerd/linkerd2/pkg/version.Version=${finalAttrs.src.tag}"
   ];
 
   nativeBuildInputs = [ installShellFiles ];
@@ -51,7 +51,7 @@ buildGoModule rec {
 
   doInstallCheck = true;
   installCheckPhase = ''
-    $out/bin/linkerd version --client | grep ${src.rev} > /dev/null
+    $out/bin/linkerd version --client | grep ${finalAttrs.src.tag} > /dev/null
   '';
 
   passthru.updateScript = (./. + "/update-stable.sh");
@@ -65,4 +65,4 @@ buildGoModule rec {
     maintainers = [
     ];
   };
-}
+})
