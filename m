From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] restic: use fusermount3
Date: Sun, 20 Dec 2026 21:26:06 +0000
Message-ID: <605224.patch.25f702568a11@nixpkgs.nixlore.dev>
In-Reply-To: <605224@nixpkgs.nixlore.dev>
References: <605224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605224/commits/25f702568a1143293ececd7f76e0cea4a2cfcc41
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 4d8a4a21a091aa5669c1235788a380470088329f)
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
