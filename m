From: "Thomas Tuegel" <ttuegel@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] dropbox: pass along positional parameters to exec
Date: Thu, 30 Nov 2017 12:43:15 +0000
Message-ID: <32201.patch.085bcb23e167@nixpkgs.nixlore.dev>
In-Reply-To: <32201@nixpkgs.nixlore.dev>
References: <32201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32201/commits/085bcb23e1677b2543109b13ed180c6cf237d45b
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 7e7fbebed917a5151c2f6d45f1afcc4cf1d826d6)
---
 pkgs/applications/networking/dropbox/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/dropbox/default.nix b/pkgs/applications/networking/dropbox/default.nix
index 27052454e7a4..d33ba5266f77 100644
--- a/pkgs/applications/networking/dropbox/default.nix
+++ b/pkgs/applications/networking/dropbox/default.nix
@@ -69,7 +69,7 @@ buildFHSUserEnv {
         rm "$installer"
     fi
 
-    exec "$HOME/.dropbox-dist/dropboxd"
+    exec "$HOME/.dropbox-dist/dropboxd" "$@"
   '';
 
   meta = with lib; {
