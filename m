From: "Abhinav Gupta" <mail@abhinavg.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git-spice: rename binary to match upstream
Date: Sun, 20 Dec 2026 01:39:46 +0000
Message-ID: <604896.patch.295f28ee5999@nixpkgs.nixlore.dev>
In-Reply-To: <604896@nixpkgs.nixlore.dev>
References: <604896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604896/commits/295f28ee5999184b669baecff8a922f5350e546b
X-GitHub-Login: abhinav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The git-spice binary was renamed from 'gs' to 'git-spice' in v0.24,
and the compatibility alias 'gs' was removed in v0.25.

Ref:

- [0.24 release notes](https://github.com/abhinav/git-spice/blob/main/CHANGELOG.md#v0240---2026-02-22)
- [0.25 release notes](https://github.com/abhinav/git-spice/blob/main/CHANGELOG.md#v0250---2026-04-06)

This updates the git-spice derivation to the correct name
for the installed binary.
---
 doc/release-notes/rl-2705.section.md  |  4 ++++
 pkgs/by-name/gi/git-spice/package.nix | 17 +++++++++++------
 2 files changed, 15 insertions(+), 6 deletions(-)

diff --git a/doc/release-notes/rl-2705.section.md b/doc/release-notes/rl-2705.section.md
index f15fe0add983..87770d61af8e 100644
--- a/doc/release-notes/rl-2705.section.md
+++ b/doc/release-notes/rl-2705.section.md
@@ -72,6 +72,10 @@
   CLI interface has changed, and coverage files generated before may be rejected.
   See the [upstream changelog](https://github.com/gcovr/gcovr/blob/8.9/CHANGELOG.rst) for details.
 
+- The main binary of `git-spice`has been renamed from `gs` to `git-spice`.
+  This matches the name used by the upstream project.
+  See [upstream release notes](https://abhinav.github.io/git-spice/changelog/#v0250-2026-04-06) for details.
+
 - `gpaste` has been updated from 45.5 to [51.3](https://github.com/Keruspe/GPaste/blob/v51.3/NEWS).
   It is now a GTK 4 and libadwaita application, which drops the GTK 3 `libgpaste-gtk3` library, and its D-Bus interface moved to `org.gnome.GPaste3`, so third-party clients need updating.
   The GNOME Shell extension requires GNOME Shell 51.
diff --git a/pkgs/by-name/gi/git-spice/package.nix b/pkgs/by-name/gi/git-spice/package.nix
index 97efceff1df6..a3b152638ebb 100644
--- a/pkgs/by-name/gi/git-spice/package.nix
+++ b/pkgs/by-name/gi/git-spice/package.nix
@@ -36,11 +36,16 @@ buildGoModule (finalAttrs: {
 
   __darwinAllowLocalNetworking = true;
 
-  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
-    installShellCompletion --cmd gs \
-      --bash <($out/bin/gs shell completion bash) \
-      --zsh <($out/bin/gs shell completion zsh) \
-      --fish <($out/bin/gs shell completion fish)
+  postInstall = ''
+    # Import path ends in "gs", so we get a "gs" binary,
+    # but the binary is intended to be called "git-spice".
+    mv "$out/bin/gs" "$out/bin/git-spice"
+  ''
+  + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd git-spice \
+      --bash <($out/bin/git-spice shell completion bash) \
+      --zsh <($out/bin/git-spice shell completion zsh) \
+      --fish <($out/bin/git-spice shell completion fish)
   '';
 
   passthru.updateScript = nix-update-script { };
@@ -51,6 +56,6 @@ buildGoModule (finalAttrs: {
     changelog = "https://github.com/abhinav/git-spice/blob/${finalAttrs.src.rev}/CHANGELOG.md";
     license = lib.licenses.gpl3Only;
     maintainers = [ lib.maintainers.vinnymeller ];
-    mainProgram = "gs";
+    mainProgram = "git-spice";
   };
 })
