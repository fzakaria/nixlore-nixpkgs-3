From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/11] neovim: use libluv instead of luv
Date: Wed, 19 Feb 2020 12:01:56 +0000
Message-ID: <80528.patch.838fdbb891a3@nixpkgs.nixlore.dev>
In-Reply-To: <80528@nixpkgs.nixlore.dev>
References: <80528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80528/commits/838fdbb891a3d7d468e89e5b96e5c54ef2534dea
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/neovim/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/neovim/default.nix b/pkgs/applications/editors/neovim/default.nix
index d7471e3fbd35..94a8b54a4c31 100644
--- a/pkgs/applications/editors/neovim/default.nix
+++ b/pkgs/applications/editors/neovim/default.nix
@@ -14,7 +14,7 @@ let
   neovimLuaEnv = lua.withPackages(ps:
     (with ps; [ lpeg luabitop mpack ]
     ++ optionals doCheck [
-        nvim-client luv coxpcall busted luafilesystem penlight inspect
+        nvim-client libluv coxpcall busted luafilesystem penlight inspect
       ]
     ));
 in
@@ -44,7 +44,7 @@ in
       libtermkey
       libuv
       libvterm-neovim
-      lua.pkgs.luv
+      lua.pkgs.libluv
       msgpack
       ncurses
       neovimLuaEnv
