From: "Gabriel Matozo" <69991354+GabrielMatozo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] gronx: 0.4.0 -> 0.4.1
Date: Sun, 20 Dec 2026 13:43:52 +0000
Message-ID: <605067.patch.e9039f002c16@nixpkgs.nixlore.dev>
In-Reply-To: <605067@nixpkgs.nixlore.dev>
References: <605067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605067/commits/e9039f002c16cd168e7c5670e761bf9d3bcbf3b7
X-GitHub-Login: GabrielMatozo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261220134352.79mrExHK1WXWEYO-fgyldGWWv8h1307FGDFKujpVMt0@z>

Update to the bug-fix release, which also enables the completions and man features so the installed completions/man page match the binary.
---
 pkgs/by-name/gr/gronx/Cargo.lock  | 2 +-
 pkgs/by-name/gr/gronx/package.nix | 6 ++++--
 2 files changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gr/gronx/Cargo.lock b/pkgs/by-name/gr/gronx/Cargo.lock
index 0bfe9540bbca..6d7dabe619c8 100644
--- a/pkgs/by-name/gr/gronx/Cargo.lock
+++ b/pkgs/by-name/gr/gronx/Cargo.lock
@@ -199,7 +199,7 @@ dependencies = [
 
 [[package]]
 name = "gronx"
-version = "0.4.0"
+version = "0.4.1"
 dependencies = [
  "clap",
  "clap_complete",
diff --git a/pkgs/by-name/gr/gronx/package.nix b/pkgs/by-name/gr/gronx/package.nix
index 27c4262af198..3ae4520c2268 100644
--- a/pkgs/by-name/gr/gronx/package.nix
+++ b/pkgs/by-name/gr/gronx/package.nix
@@ -7,17 +7,19 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "gronx";
-  version = "0.4.0";
+  version = "0.4.1";
 
   src = fetchFromGitHub {
     owner = "GabrielMatozo";
     repo = "gronx";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-7oVS/qnSL5ujgEpqwn5GaN4eBTrKPfrSHopwuTEYLOc=";
+    hash = "sha256-/cmGjeDiYdTmPs38+P+tN4gDrFYMiFTNc/L2n73pCdc=";
   };
 
   cargoLock.lockFile = ./Cargo.lock;
 
+  buildFeatures = [ "completions" "man" ];
+
   nativeBuildInputs = [ installShellFiles ];
 
   postInstall = ''
