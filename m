From: "LucasFA" <23667494+LucasFA@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pass: remove broken tombPluginSupport option
Date: Tue, 29 Dec 2026 16:01:24 +0000
Message-ID: <608984.patch.c5dc6c64f0a7@nixpkgs.nixlore.dev>
In-Reply-To: <608984@nixpkgs.nixlore.dev>
References: <608984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608984/commits/c5dc6c64f0a7a4c2613d7250b925801d7eafce1f
X-GitHub-Login: LucasFA
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This option is broken as the extension `passExtensions.tomb` is actually
named `passExtensions.pass-tomb`. The option on its own actually did
nothing and fails to evaluate with `withExtensions` in the case it is
present.

Includes a backwards incompatibility note for users who may have
had this option set unknowingly.

Assisted-By: Claude Opus 5.6 <noreply@anthropic.com>
---
 doc/release-notes/rl-2705.section.md | 2 ++
 pkgs/by-name/pa/pass/package.nix     | 6 +-----
 2 files changed, 3 insertions(+), 5 deletions(-)

diff --git a/doc/release-notes/rl-2705.section.md b/doc/release-notes/rl-2705.section.md
index da23d54d4085..1e22fe387288 100644
--- a/doc/release-notes/rl-2705.section.md
+++ b/doc/release-notes/rl-2705.section.md
@@ -78,6 +78,8 @@
 
 - `vimPlugins.nvim-treesitter-legacy` has been dropped, as the rewrite (`vimPlugins.nvim-treesitter`) has replaced it.
 
+- The `pass` package has removed the `tombPluginSupport` argument. Use `pass.withExtensions (e: [ e.pass-tomb ])` instead.
+
 - `buildDartApplication` and `buildFlutterApplication` now enable `strictDeps` and `structuredAttrs` by default.
   The `extraWrapProgramArgs` argument now expects a list rather than a string.
 
diff --git a/pkgs/by-name/pa/pass/package.nix b/pkgs/by-name/pa/pass/package.nix
index 17f42a7e2dba..e82bc08d0473 100644
--- a/pkgs/by-name/pa/pass/package.nix
+++ b/pkgs/by-name/pa/pass/package.nix
@@ -30,9 +30,6 @@
   wl-clipboard ? null,
   ydotool ? null,
   dmenu-wayland ? null,
-
-  # For backwards-compatibility
-  tombPluginSupport ? false,
 }:
 
 assert x11Support -> xclip != null;
@@ -64,8 +61,7 @@ let
           else
             extensionDerivation
         ) passExtensions
-      )
-      ++ lib.optional tombPluginSupport passExtensions.tomb;
+      );
     in
     buildEnv {
       name = "${pass.meta.mainProgram}-env";
