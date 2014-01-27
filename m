From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Set zsh environment for login shells only
Date: Mon, 27 Jan 2014 00:03:08 +0000
Message-ID: <1609.patch.a96ee922b945@nixpkgs.nixlore.dev>
In-Reply-To: <1609@nixpkgs.nixlore.dev>
References: <1609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1609/commits/a96ee922b9456be978ec40dac3be7cf7e340fffa
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Environment variables should be set in `/etc/zprofile` where they will
only be loaded for login shells. They were being set in `/etc/zshenv`;
as a result, *every* new zsh invocation was like a new login shell.
After this change, environment variables are set in zsh as they are in
bash (as they should be).
---
 nixos/modules/programs/zsh/zsh.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/programs/zsh/zsh.nix b/nixos/modules/programs/zsh/zsh.nix
index cff751934d7d..aaf18a20c676 100644
--- a/nixos/modules/programs/zsh/zsh.nix
+++ b/nixos/modules/programs/zsh/zsh.nix
@@ -86,14 +86,12 @@ in
 
     programs.zsh = {
 
-      shellInit = ''
+      loginShellInit = ''
         . ${config.system.build.setEnvironment}
 
-        ${cfge.shellInit}
+        ${cfge.loginShellInit};
       '';
 
-      loginShellInit = cfge.loginShellInit;
-
       interactiveShellInit = ''
         ${cfge.interactiveShellInit}
 
