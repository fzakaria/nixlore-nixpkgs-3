From: "Bryan Richter" <b@chreekat.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vim: Set softtabstop in nix filetype plugin
Date: Fri, 20 Apr 2018 14:51:32 +0000
Message-ID: <39260.patch.16bfd5a2be51@nixpkgs.nixlore.dev>
In-Reply-To: <39260@nixpkgs.nixlore.dev>
References: <39260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39260/commits/16bfd5a2be51c0b42d0cb5691c41dd8f1913e15b
X-GitHub-Login: chreekat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/ft-nix-support.patch | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vim/ft-nix-support.patch b/pkgs/applications/editors/vim/ft-nix-support.patch
index 25fd4b6ad9fa..5feb9c879517 100644
--- a/pkgs/applications/editors/vim/ft-nix-support.patch
+++ b/pkgs/applications/editors/vim/ft-nix-support.patch
@@ -92,5 +92,5 @@ new file mode 100644
 +let b:did_ftplugin = 1
 +
 +" coding conventions
-+setlocal shiftwidth=2 expandtab
-+let b:undo_ftplugin = "setlocal sw< et<"
++setlocal shiftwidth=2 expandtab softtabstop=2
++let b:undo_ftplugin = "setlocal sw< et< sts<"
