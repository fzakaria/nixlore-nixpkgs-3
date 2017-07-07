From: "Nicholas Clarke" <nick@topos.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] Don't build separate bin output for alex.
Date: Fri, 07 Jul 2017 14:24:50 +0000
Message-ID: <27209.patch.a1d78fa5bc92@nixpkgs.nixlore.dev>
In-Reply-To: <27209@nixpkgs.nixlore.dev>
References: <27209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27209/commits/a1d78fa5bc92d4946a9c8ecdcf71ad548e11cb0b
X-GitHub-Login: nc6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It has files in /usr/share which reference the bin output.
---
 pkgs/development/haskell-modules/configuration-nix.nix | 3 +++
 pkgs/development/haskell-modules/lib.nix               | 2 ++
 2 files changed, 5 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
index 36f5f28f2f81..83ed62c7de06 100644
--- a/pkgs/development/haskell-modules/configuration-nix.nix
+++ b/pkgs/development/haskell-modules/configuration-nix.nix
@@ -489,4 +489,7 @@ self: super: builtins.intersectAttrs super {
   # Without this override, the builds lacks pkg-config.
   opencv-extra = addPkgconfigDepend super.opencv-extra (pkgs.opencv3.override { enableContrib = true; });
 
+  # Alex has some weird files in /usr/share that create a cyclic ref with
+  # its bin dir.
+  alex = hasNoBinOutput super.alex;
 }
diff --git a/pkgs/development/haskell-modules/lib.nix b/pkgs/development/haskell-modules/lib.nix
index 518c3c82e6cd..fbfd5ae6b94a 100644
--- a/pkgs/development/haskell-modules/lib.nix
+++ b/pkgs/development/haskell-modules/lib.nix
@@ -142,6 +142,8 @@ rec {
   overrideSrc = drv: { src, version ? drv.version }:
     overrideCabal drv (_: { inherit src version; editedCabalFile = null; });
 
+  hasNoBinOutput = drv: overrideCabal drv (drv: { enableSeparateBinOutput = false; });
+
   installOutputs = drv: outputs: overrideCabal drv
     (drv: { outputsToInstall = outputs; });
 }
