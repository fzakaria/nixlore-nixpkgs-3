From: "Daniel Woffinden" <daw@hey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] kbfs: migrate from fuse2 to fuse3
Date: Mon, 14 Dec 2026 00:04:56 +0000
Message-ID: <602129.patch.ab3777a09f57@nixpkgs.nixlore.dev>
In-Reply-To: <602129@nixpkgs.nixlore.dev>
References: <602129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602129/commits/ab3777a09f57719ae90cce9c69536fa036848f53
X-GitHub-Login: dwoffinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214000456.bf14WipDm9mXCgKs23w-7h3yZ5sQ7Bbhv4XsBlzyOlE@z>

fuse2 (and therefore fusermount) were removed in
https://github.com/NixOS/nixpkgs/issues/526161,
causing kbfs to fail to mount:

```
[WARN kbfs mounter.go:123] 014 fusermount unmount resulted in unknown error: output=[]; err=exec: "fusermount": executable file not found in $PATH
[WARN kbfs mounter.go:40] 015 KBFS failed to FUSE mount at /home/daw/keybase: fusermount: exec: "fusermount": executable file not found in $PATH
[ERRO kbfs mount_interrupter.go:52] 016 Mounting the filesystem failed: fusermount: exec: "fusermount": executable file not found in $PATH
```

Patch kbfs, and its vendored dependencies, to use fusermount3 instead.

Also explicitly add fuse3 to the path with a wrapper (prior to
https://github.com/NixOS/nixpkgs/commit/ef352e5401b276b155a93cba39e6a02ac2d7ebfc,
fusermount was ambiently enabled on NixOS).

Assisted-by: Antigravity (Gemini 4 Carbon)
---
 pkgs/by-name/kb/kbfs/package.nix | 24 ++++++++++++++++++++++++
 1 file changed, 24 insertions(+)

diff --git a/pkgs/by-name/kb/kbfs/package.nix b/pkgs/by-name/kb/kbfs/package.nix
index 5353aa455aee..2cee663a3c1b 100644
--- a/pkgs/by-name/kb/kbfs/package.nix
+++ b/pkgs/by-name/kb/kbfs/package.nix
@@ -1,7 +1,10 @@
 {
   lib,
+  stdenv,
   buildGoModule,
+  fuse3,
   keybase,
+  makeBinaryWrapper,
 }:
 
 buildGoModule {
@@ -16,6 +19,27 @@ buildGoModule {
     "kbfs/kbfsgit/git-remote-keybase"
   ];
 
+  nativeBuildInputs = lib.optionals stdenv.hostPlatform.isLinux [
+    makeBinaryWrapper
+  ];
+
+  postConfigure = lib.optionalString stdenv.hostPlatform.isLinux ''
+    substituteInPlace kbfs/libfuse/mounter.go \
+      --replace-fail '"fusermount"' '"fusermount3"'
+    substituteInPlace vendor/bazil.org/fuse/mount_linux.go \
+      --replace-fail '"fusermount"' '"fusermount3"' \
+      --replace-fail 'fusermount: failed to open' 'fusermount3: failed to open' \
+      --replace-fail 'fusermount: failed to access mountpoint ' 'fusermount3: failed to access mountpoint '
+    substituteInPlace vendor/bazil.org/fuse/unmount_linux.go \
+      --replace-fail '"fusermount"' '"fusermount3"'
+  '';
+
+  # Use --suffix so /run/wrappers/bin/fusermount3 takes precedence on NixOS.
+  postInstall = lib.optionalString stdenv.hostPlatform.isLinux ''
+    wrapProgram $out/bin/kbfsfuse \
+      --suffix PATH : "${lib.makeBinPath [ fuse3 ]}"
+  '';
+
   tags = [ "production" ];
   ldflags = [
     "-s"
