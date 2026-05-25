From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] linkerd_edge: modernize derivation
Date: Mon, 25 May 2026 16:34:30 +0000
Message-ID: <524092.patch.1dcab8124af5@nixpkgs.nixlore.dev>
In-Reply-To: <524092@nixpkgs.nixlore.dev>
References: <524092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524092/commits/1dcab8124af5ac53d106521c989647a415d1fbd8
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/linkerd_edge/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/li/linkerd_edge/package.nix b/pkgs/by-name/li/linkerd_edge/package.nix
index 7ae5d652409e..d8a95526bc92 100644
--- a/pkgs/by-name/li/linkerd_edge/package.nix
+++ b/pkgs/by-name/li/linkerd_edge/package.nix
@@ -6,7 +6,7 @@
   installShellFiles,
 }:
 
-buildGoModule rec {
+buildGoModule (finalAttrs: {
   pname = "linkerd-edge";
   version = "25.7.4";
   vendorHash = "sha256-6cUWeJA0nxUMd+mrrHccPu9slebwZGUR0yGxev3k4ls=";
@@ -14,8 +14,8 @@ buildGoModule rec {
   src = fetchFromGitHub {
     owner = "linkerd";
     repo = "linkerd2";
-    rev = "edge-${version}";
-    sha256 = "19s32frf6ymfv88zvinakqh23yp7zlcj6dcyzlkkviayf4gk270x";
+    tag = "edge-${finalAttrs.version}";
+    hash = "sha256-HRwxH3FexT0n/Z41Ixn95/ohIJ7Kxv0R2q5647ITQ6c=";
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
 
   passthru.updateScript = (./. + "/update-edge.sh");
@@ -65,4 +65,4 @@ buildGoModule rec {
     maintainers = [
     ];
   };
-}
+})
