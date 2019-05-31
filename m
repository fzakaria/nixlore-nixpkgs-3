From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emacsqlite: strip binary
Date: Fri, 31 May 2019 02:33:38 +0000
Message-ID: <62272.patch.62e61b9e4b74@nixpkgs.nixlore.dev>
In-Reply-To: <62272@nixpkgs.nixlore.dev>
References: <62272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62272/commits/62e61b9e4b745e5aad2fee6529afa5b85245124e
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Had gcc in closure which is not wanted. Use stripDebugList to make it
strip in share/.
---
 pkgs/top-level/emacs-packages.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/emacs-packages.nix b/pkgs/top-level/emacs-packages.nix
index 9151975bec75..f1fdf30f61c2 100644
--- a/pkgs/top-level/emacs-packages.nix
+++ b/pkgs/top-level/emacs-packages.nix
@@ -166,6 +166,7 @@ let
       cd sqlite
       make
     '';
+    stripDebugList = [ "share" ];
     packageRequires = [ emacs emacsql ];
     meta = {
       homepage = "https://melpa.org/#/emacsql-sqlite";
