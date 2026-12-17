From: "Adam Dinwoodie" <adam@dinwoodie.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kakounePlugins.hop-kak: avoid leaveDotGit for hash stability
Date: Thu, 17 Dec 2026 11:03:53 +0000
Message-ID: <603638.patch.1ddbb49fb50b@nixpkgs.nixlore.dev>
In-Reply-To: <603638@nixpkgs.nixlore.dev>
References: <603638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603638/commits/1ddbb49fb50ba3289e980c35fa9f609806cf748b
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using leaveDotGit with fetchgit makes it difficult to make a source
package reproducible because the contents of the .git directory are
unstable.  Drop leaveDotGit from the the build of hop-kak's source, and
provide a fake git executable at build time that provides the same
information as hop-kak's build script expects without relying on a .git
directory existing.

At least on x86_64-linux, the output derivation is byte-for-byte
identical before and after this change.
---
 .../editors/kakoune/plugins/overrides.nix     | 36 +++++++++++++------
 1 file changed, 25 insertions(+), 11 deletions(-)

diff --git a/pkgs/applications/editors/kakoune/plugins/overrides.nix b/pkgs/applications/editors/kakoune/plugins/overrides.nix
index 088ca3af6df5..20750b1324a8 100644
--- a/pkgs/applications/editors/kakoune/plugins/overrides.nix
+++ b/pkgs/applications/editors/kakoune/plugins/overrides.nix
@@ -15,6 +15,7 @@
   lua5_5,
   plan9port,
   rustPlatform,
+  writeShellApplication,
 }:
 
 self: super: {
@@ -153,24 +154,37 @@ self: super: {
     '';
   });
 
-  hop-kak = rustPlatform.buildRustPackage {
+  hop-kak = rustPlatform.buildRustPackage (finalAttrs: {
     pname = "hop-kak";
     version = "0.2.0";
 
     src = fetchgit {
       url = "https://git.sr.ht/~hadronized/hop.kak";
       rev = "7314ec64809a69e0044ba7ec57a18b43e3b5f005";
-      sha256 = "stmGZQU0tp+5xxrexKMzwSwHj5F/F4HzDO9BorNWC3w=";
-
-      # this package uses git to put the commit hash in the
-      # help dialog, so leave the .git folder so the command
-      # succeeds.
-      leaveDotGit = true;
+      hash = "sha256-/J1iOkM+fkWXGYmzSS72mcBjY2Ew9Rx48I6cO+wlk3E=";
     };
 
-    nativeBuildInputs = [
-      git
-    ];
+    # build.rs runs `git` to get the revision to use in the help text.  We
+    # don't want to keep the .git directory in the src output, so instead
+    # provide a fake git package at runtime that provides the same information
+    # when invoked as expected, and errors out otherwise.
+    nativeBuildInputs =
+      let
+        fakeGit = writeShellApplication {
+          name = "git";
+          text = ''
+            if (( $# == 3 )) && [[ "$1" = rev-parse && "$2" = --short && "$3" = HEAD ]]; then
+                printf '%s\n' ${lib.escapeShellArg (lib.sources.shortRev finalAttrs.src.rev)}
+            else
+                echo 'fake git wrapper called with unexpected arguments:' >&2
+                printf '%q ' "$@" >&2
+                printf '\n' >&2
+                exit 64 # EX_USAGE
+            fi
+          '';
+        };
+      in
+      [ fakeGit ];
 
     cargoHash = "sha256-cgUBa0rgfJFnosCgD20G1rlOl/nyXJ9bA9SSf4BuqAs=";
 
@@ -186,7 +200,7 @@ self: super: {
       maintainers = with lib.maintainers; [ oleina ];
       platforms = lib.platforms.all;
     };
-  };
+  });
 
   quickscope-kak = buildKakounePluginFrom2Nix rec {
     pname = "quickscope-kak";
