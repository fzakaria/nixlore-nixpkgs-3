From: "Jan Fooken" <dev@janvhs.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] nixos/gdm: allow gnome-initial-setup to authenticate via PAM
Date: Fri, 30 Oct 2026 19:09:14 +0000
Message-ID: <581083.patch.0a0b8a49e1eb@nixpkgs.nixlore.dev>
In-Reply-To: <581083@nixpkgs.nixlore.dev>
References: <581083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581083/commits/0a0b8a49e1eb3761fee00206d9d9d37df6d153c9
X-GitHub-Login: janvhs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GNOME Initial Setup runs via its own user and group, it needs to be
permitted to authenticate.  This change follows GDM upstream.
---
 nixos/modules/services/display-managers/gdm.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/display-managers/gdm.nix b/nixos/modules/services/display-managers/gdm.nix
index 442d022cb79b..baa3bd34abf6 100644
--- a/nixos/modules/services/display-managers/gdm.nix
+++ b/nixos/modules/services/display-managers/gdm.nix
@@ -419,7 +419,7 @@ in
               args = lib.mkAfter [
                 "user"
                 "ingroup"
-                "gdm"
+                "gdm:gnome-initial-setup"
               ];
             }
             {
@@ -439,7 +439,7 @@ in
               args = lib.mkAfter [
                 "user"
                 "ingroup"
-                "gdm"
+                "gdm:gnome-initial-setup"
               ];
             }
             {
@@ -467,7 +467,7 @@ in
               args = lib.mkAfter [
                 "user"
                 "ingroup"
-                "gdm"
+                "gdm:gnome-initial-setup"
               ];
             }
             {
