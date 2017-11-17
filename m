From: "Thomas Tuegel" <ttuegel@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] dropbox: pass along positional parameters to exec
Date: Fri, 17 Nov 2017 18:05:16 +0000
Message-ID: <31772.patch.7e7fbebed917@nixpkgs.nixlore.dev>
In-Reply-To: <31772@nixpkgs.nixlore.dev>
References: <31772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31772/commits/7e7fbebed917a5151c2f6d45f1afcc4cf1d826d6
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
