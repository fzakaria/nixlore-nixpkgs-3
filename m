From: "Timo Kaufmann" <timokau@zoho.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] neovim-qt: add desktop file to wrapper
Date: Thu, 10 Jan 2019 20:38:25 +0000
Message-ID: <53777.patch.f5e0fc9f2220@nixpkgs.nixlore.dev>
In-Reply-To: <53777@nixpkgs.nixlore.dev>
References: <53777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53777/commits/f5e0fc9f22202cbcf797f5ff4b7aa167da279912
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My recent change in #53447 caused neovim-qt to no longer be recognized
as a desktop application.
---
 pkgs/applications/editors/neovim/qt.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/applications/editors/neovim/qt.nix b/pkgs/applications/editors/neovim/qt.nix
index d562557ae005..3004bf544c42 100644
--- a/pkgs/applications/editors/neovim/qt.nix
+++ b/pkgs/applications/editors/neovim/qt.nix
@@ -58,6 +58,10 @@ in
     '' else ''
       makeWrapper '${unwrapped}/bin/nvim-qt' "$out/bin/nvim-qt" \
         --prefix PATH : "${neovim}/bin"
+
+      # link .desktop file
+      mkdir -p "$out/share"
+      ln -s '${unwrapped}/share/applications' "$out/share/applications"
     '';
 
     preferLocalBuild = true;
