From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 087/100] restic: use fusermount3
Date: Sun, 11 Jan 2026 05:18:44 +0000
Message-ID: <478929.patch.4658b93886bd@nixpkgs.nixlore.dev>
In-Reply-To: <478929@nixpkgs.nixlore.dev>
References: <478929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478929/commits/4658b93886bd924d890f16d612913ac73f06b14b
X-GitHub-Login: DeimElias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/restic/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/re/restic/package.nix b/pkgs/by-name/re/restic/package.nix
index 6a4fc37a419a..b9cf7f13b8af 100644
--- a/pkgs/by-name/re/restic/package.nix
+++ b/pkgs/by-name/re/restic/package.nix
@@ -54,6 +54,14 @@ buildGoModule (finalAttrs: {
     rm cmd/restic/cmd_mount_integration_test.go
   '';
 
+  postConfigure = ''
+    substituteInPlace vendor/github.com/anacrolix/fuse/mount_linux.go \
+                      vendor/github.com/anacrolix/fuse/unmount_linux.go \
+      --replace-fail '"fusermount"' '"fusermount3"'
+    substituteInPlace vendor/github.com/anacrolix/fuse/mount_linux.go \
+      --replace-fail '`fusermount: ' '`fusermount3: '
+  '';
+
   postInstall = ''
     wrapProgram $out/bin/restic \
       --prefix PATH : "${
