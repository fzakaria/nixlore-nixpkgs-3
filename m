From: "PierreBorine" <git@thecakeis.top>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hyprscratch: 0.7.0 -> 0.7.1
Date: Thu, 17 Dec 2026 22:24:00 +0000
Message-ID: <603973.patch.f2d80764f1f9@nixpkgs.nixlore.dev>
In-Reply-To: <603973@nixpkgs.nixlore.dev>
References: <603973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603973/commits/f2d80764f1f93b725cb379244509861742baaf18
X-GitHub-Login: PierreBorine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hyprscratch/package.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/hy/hyprscratch/package.nix b/pkgs/by-name/hy/hyprscratch/package.nix
index 535fbd158879..7709b1ad0c28 100644
--- a/pkgs/by-name/hy/hyprscratch/package.nix
+++ b/pkgs/by-name/hy/hyprscratch/package.nix
@@ -7,20 +7,25 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "hyprscratch";
-  version = "0.7.0";
+  version = "0.7.1";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "sashetophizika";
     repo = "hyprscratch";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-0zSlqkPXu+IBpS4bnkzwaieIzSYbIgpT0mtVwrsas9Y=";
+    hash = "sha256-2H/lRPX8jREzr99ZNv9do7ChdfcvdptSpugRpEiiY5o=";
   };
 
-  cargoHash = "sha256-UImnXfkn9LBEywbm/sud1obXSn99HZmxNWBEYIqUhn0=";
+  cargoHash = "sha256-LtSVnPII86nIR+hIaiTGL0KL2ykVEPC6mZ1SmgimGtY=";
 
   nativeBuildInputs = [ versionCheckHook ];
 
+  postInstall = ''
+    mkdir -p $out/share/hypr
+    $out/bin/hyprscratch install-lua $out/share/hypr/hyprscratch.lua
+  '';
+
   passthru.updateScript = nix-update-script { };
 
   checkFlags = [ "skip=scratchpad::tests::test_named_workspace" ];
