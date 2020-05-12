From: "Mitchell Hashimoto" <mitchell.hashimoto@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimUtils: customize accepts alternate vimExecutable value
Date: Tue, 12 May 2020 00:57:38 +0000
Message-ID: <87639.patch.b6a3f8d2cde3@nixpkgs.nixlore.dev>
In-Reply-To: <87639@nixpkgs.nixlore.dev>
References: <87639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87639/commits/b6a3f8d2cde3537e5fe14dce454c16314ee8fbeb
X-GitHub-Login: mitchellh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This enables vim implementations that don't strictly use the "vim" and
"gvim" pattern for CLI and graphical respectively to still be wrapped
using customize so that a vimrc can be generated.

The primary example is MacVim on Darwin, which uses "vim" and "mvim".
---
 pkgs/misc/vim-plugins/vim-utils.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/misc/vim-plugins/vim-utils.nix b/pkgs/misc/vim-plugins/vim-utils.nix
index 5e1703c8cc36..1ea75b02cd45 100644
--- a/pkgs/misc/vim-plugins/vim-utils.nix
+++ b/pkgs/misc/vim-plugins/vim-utils.nix
@@ -399,9 +399,11 @@ rec {
       wrapGui ? false,
       vimExecutableName ? name,
       gvimExecutableName ? (lib.concatStrings [ "g" name ]),
+      vimExecutable ? "vim",
+      gvimExecutable ? "gvim",
     }: vimWithRC {
-      vimExecutable = "${vim}/bin/vim";
-      gvimExecutable = "${vim}/bin/gvim";
+      vimExecutable = "${vim}/bin/${vimExecutable}";
+      gvimExecutable = "${vim}/bin/${gvimExecutable}";
       inherit name wrapManual wrapGui vimExecutableName gvimExecutableName;
       vimrcFile = vimrcFile vimrcConfig;
       vimManPages = buildEnv {
