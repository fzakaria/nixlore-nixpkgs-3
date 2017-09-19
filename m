From: "Thomas Tuegel" <ttuegel@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] alacritty: respect pre- and post-hooks of overridden phases
Date: Tue, 19 Sep 2017 19:23:54 +0000
Message-ID: <29572.patch.7174ac2897e7@nixpkgs.nixlore.dev>
In-Reply-To: <29572@nixpkgs.nixlore.dev>
References: <29572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29572/commits/7174ac2897e72dcbac52a80c2c33e822eac345a9
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failing to `runHook` when overriding phases can have unpredictable results.
---
 pkgs/applications/misc/alacritty/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/applications/misc/alacritty/default.nix b/pkgs/applications/misc/alacritty/default.nix
index 2316ce5ab298..bfd8730d2540 100644
--- a/pkgs/applications/misc/alacritty/default.nix
+++ b/pkgs/applications/misc/alacritty/default.nix
@@ -47,16 +47,24 @@ buildRustPackage rec {
   ] ++ rpathLibs;
 
   patchPhase = ''
+    runHook prePatch
+
     substituteInPlace copypasta/src/x11.rs \
       --replace Command::new\(\"xclip\"\) Command::new\(\"${xclip}/bin/xclip\"\)
+
+    runHook postPatch
   '';
 
   installPhase = ''
+    runHook preInstall
+
     mkdir -p $out/bin
     for f in $(find target/release -maxdepth 1 -type f); do
       cp $f $out/bin
     done;
     patchelf --set-rpath "${stdenv.lib.makeLibraryPath rpathLibs}" $out/bin/alacritty
+
+    runHook postInstall
   '';
 
   dontPatchELF = true;
