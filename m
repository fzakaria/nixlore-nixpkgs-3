From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] luarocks: use Lua 5.5 by default
Date: Fri, 16 Oct 2026 00:25:07 +0000
Message-ID: <574651.patch.134c9753ca87@nixpkgs.nixlore.dev>
In-Reply-To: <574651@nixpkgs.nixlore.dev>
References: <574651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574651/commits/134c9753ca8794f7eab5176a011ec0f6b8512ca7
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build and install rocks for Lua 5.5 with the ordinary top-level command.
Keep older versioned commands available and leave the independent
Lua 5.2 package generator unchanged.

Assisted-by: Codex (GPT-6.1-Sol)
---
 doc/release-notes/rl-2705.section.md | 3 +++
 pkgs/top-level/all-packages.nix      | 2 +-
 2 files changed, 4 insertions(+), 1 deletion(-)

diff --git a/doc/release-notes/rl-2705.section.md b/doc/release-notes/rl-2705.section.md
index b4631cf489dc..5cb112a3fad8 100644
--- a/doc/release-notes/rl-2705.section.md
+++ b/doc/release-notes/rl-2705.section.md
@@ -53,6 +53,9 @@
 
 - `vimPlugins.nvim-treesitter-legacy` has been dropped, as the rewrite (`vimPlugins.nvim-treesitter`) has replaced it.
 
+- The top-level `luarocks` package now builds and installs rocks for Lua 5.5 by default instead of Lua 5.2.
+  Use `lua52Packages.luarocks` to keep targeting Lua 5.2.
+
 - `buildDartApplication` and `buildFlutterApplication` now enable `strictDeps` and `structuredAttrs` by default.
   The `extraWrapProgramArgs` argument now expects a list rather than a string.
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a82362873bd6..ad0839952b95 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4009,7 +4009,7 @@ with pkgs;
 
   luajit = if stdenv.hostPlatform.isRiscV64 then luajit_openresty else luajit_2_1;
 
-  luarocks = lua52Packages.luarocks;
+  luarocks = lua55Packages.luarocks;
   luarocks-nix = lua52Packages.luarocks-nix;
 
   ### END OF LUA
