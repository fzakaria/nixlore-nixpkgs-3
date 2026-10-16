From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] luarocks: use Lua 5.5 by default
Date: Fri, 16 Oct 2026 00:25:07 +0000
Message-ID: <574651.patch.4a16d6f49ec9@nixpkgs.nixlore.dev>
In-Reply-To: <574651@nixpkgs.nixlore.dev>
References: <574651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574651/commits/4a16d6f49ec99ecb15d8c4c6ea00eb669e1a3b4b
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
index 61a739ef5236..e37cd7aeee3b 100644
--- a/doc/release-notes/rl-2705.section.md
+++ b/doc/release-notes/rl-2705.section.md
@@ -97,6 +97,9 @@
 
 - `perlPackages.buildPerlPackage` and `perlPackages.buildPerlModule` now enable `strictDeps` and `__structuredAttrs` by default.
 
+- The top-level `luarocks` package now builds and installs rocks for Lua 5.5 by default instead of Lua 5.2.
+  Use `lua52Packages.luarocks` to keep targeting Lua 5.2.
+
 - `egglog` has been updated from 0.4.0 to 3.0.0, with breaking language changes. See the [upstream changelog](https://github.com/egraphs-good/egglog/blob/v3.0.0/CHANGELOG.md).
 
 - `mautrix-gmessages` has been updated to 26.12, which now builds with goolm by default, and the `withGoolm` argument was removed.
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ef01b5678298..fb49bc955cd5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4000,7 +4000,7 @@ with pkgs;
 
   luajit = if stdenv.hostPlatform.isRiscV64 then luajit_openresty else luajit_2_1;
 
-  luarocks = lua52Packages.luarocks;
+  luarocks = lua55Packages.luarocks;
   luarocks-nix = lua52Packages.luarocks-nix;
 
   ### END OF LUA
