From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] ludusavi: don't save rclone store path in config
Date: Wed, 30 Dec 2026 18:03:55 +0000
Message-ID: <609515.patch.9d94412228ff@nixpkgs.nixlore.dev>
In-Reply-To: <609515@nixpkgs.nixlore.dev>
References: <609515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609515/commits/9d94412228ffdd6e5d90bad3d6a874f22457833c
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.6)
---
 pkgs/by-name/lu/ludusavi/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/lu/ludusavi/package.nix b/pkgs/by-name/lu/ludusavi/package.nix
index e7c156b5af1f..957237975bc9 100644
--- a/pkgs/by-name/lu/ludusavi/package.nix
+++ b/pkgs/by-name/lu/ludusavi/package.nix
@@ -33,6 +33,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
     hash = "sha256-rzhsB+0eLlhJQWgDy3kHvtfsTQFxRjuF7C/WPOHJnlI=";
   };
 
+  # saved store path breaks after garbage collection
+  postPatch = ''
+    substituteInPlace src/resource/config.rs \
+      --replace-fail '.map(|x| StrictPath::from(x).rendered())' '.map(|_| StrictPath::new("rclone"))'
+  '';
+
   nativeBuildInputs = [
     installShellFiles
     makeBinaryWrapper
