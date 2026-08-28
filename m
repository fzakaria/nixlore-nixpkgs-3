From: "Steven Allen" <steven@stebalien.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 072/100] llama-swap: 280 -> 288
Date: Fri, 28 Aug 2026 20:55:38 +0000
Message-ID: <557507.patch.49dbfcd0f225@nixpkgs.nixlore.dev>
In-Reply-To: <557507@nixpkgs.nixlore.dev>
References: <557507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557507/commits/49dbfcd0f225924131f65ff97ff2a81b4c592e61
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Exclude cmd/svg-generator, used upstream to generate animated SVGs for
the README; it tripped the install-phase guard and broke nixpkgs-update.

Release notes:

- https://github.com/mostlygeek/llama-swap/blob/main/changelog/v281.md
- https://github.com/mostlygeek/llama-swap/blob/main/changelog/v282.md
- https://github.com/mostlygeek/llama-swap/blob/main/changelog/v283.md
- https://github.com/mostlygeek/llama-swap/blob/main/changelog/v284.md
- https://github.com/mostlygeek/llama-swap/blob/main/changelog/v285.md
- https://github.com/mostlygeek/llama-swap/blob/main/changelog/v286.md
- https://github.com/mostlygeek/llama-swap/blob/main/changelog/v287.md
- https://github.com/mostlygeek/llama-swap/blob/main/changelog/v288.md

Assisted-By: Qwen3.8-Flash-Next in pi/1.12.0.
---
 pkgs/by-name/ll/llama-swap/package.nix | 7 +++++--
 pkgs/by-name/ll/llama-swap/ui.nix      | 2 +-
 2 files changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ll/llama-swap/package.nix b/pkgs/by-name/ll/llama-swap/package.nix
index e8164c2d2742..93552aa8af4f 100644
--- a/pkgs/by-name/ll/llama-swap/package.nix
+++ b/pkgs/by-name/ll/llama-swap/package.nix
@@ -21,7 +21,7 @@ let
 in
 buildGo127Module (finalAttrs: {
   pname = "llama-swap";
-  version = "280";
+  version = "288";
 
   outputs = [
     "out"
@@ -35,7 +35,7 @@ buildGo127Module (finalAttrs: {
     owner = "mostlygeek";
     repo = "llama-swap";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-6rN/iTjQvxPFrZxHGfgh82dJowmumlG+hASr/HCMrj0=";
+    hash = "sha256-vhYlomsSGxq4FZZfLeVxRciAVrOfFIGItSwn6PmG5TA=";
     # populate values that require us to use git. By doing this in postFetch we
     # can delete .git afterwards and maintain better reproducibility of the src.
     leaveDotGit = true;
@@ -100,6 +100,9 @@ buildGo127Module (finalAttrs: {
     "docbot/gensource"
     # development tool run via `go generate ./docs`; not a user-facing binary
     "docs/gen"
+    # development tool run via `go run ./cmd/svg-generator` to regenerate the
+    # animated README tour; not a user-facing binary
+    "cmd/svg-generator"
   ]
   ++ lib.optionals finalAttrs.doCheck [
     # some tests expect to execute `simple-something`; if it can't be executed
diff --git a/pkgs/by-name/ll/llama-swap/ui.nix b/pkgs/by-name/ll/llama-swap/ui.nix
index eb5f71f725d1..2f57e8072ec3 100644
--- a/pkgs/by-name/ll/llama-swap/ui.nix
+++ b/pkgs/by-name/ll/llama-swap/ui.nix
@@ -7,7 +7,7 @@
 buildNpmPackage (finalAttrs: {
   pname = "${llama-swap.pname}-ui";
   inherit (llama-swap) version src;
-  npmDepsHash = "sha256-VDw00KHXSyShQgMXop4+3lSDcXMtQmdMeOak9HX8msk=";
+  npmDepsHash = "sha256-pd8HRJu0qW4CPKeGf6pbV05KinZwrZAvC8AbOMlcRjE=";
 
   postPatch = ''
     substituteInPlace vite.config.ts \
