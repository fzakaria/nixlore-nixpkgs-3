From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 047/100] rmenu: fix build with rust 1.100
Date: Sat, 26 Dec 2026 20:32:26 +0000
Message-ID: <607759.patch.0f2050f36467@nixpkgs.nixlore.dev>
In-Reply-To: <607759@nixpkgs.nixlore.dev>
References: <607759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607759/commits/0f2050f36467c276a90292a240532db4439e35b5
X-GitHub-Login: dshatz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-6)
---
 pkgs/by-name/rm/rmenu/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/rm/rmenu/package.nix b/pkgs/by-name/rm/rmenu/package.nix
index da039707689a..13ff38c52c8f 100644
--- a/pkgs/by-name/rm/rmenu/package.nix
+++ b/pkgs/by-name/rm/rmenu/package.nix
@@ -42,6 +42,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-FIlFy3/Hih40My5fTykYjvaQEmnB3ZC5vX3lfKdW9Gk=";
 
+  # Fix build with rust ≥1.100, fixed in ashpd 0.8.2
+  postPatch = ''
+    substituteInPlace $cargoDepsCopy/*/ashpd-*/src/desktop/clipboard.rs \
+      --replace-fail 'self.0.call("SetSelection"' 'self.0.call::<()>("SetSelection"'
+  '';
+
   postInstall = ''
     # copy themes and plugins
     mkdir -p $out/themes $out/plugins/css
