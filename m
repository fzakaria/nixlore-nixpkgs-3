From: "Linus Heckemann" <git@sphalerite.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] display-managers: use xsession from nix-profile
Date: Fri, 18 Jan 2019 18:22:48 +0000
Message-ID: <54283.patch.4889643c527b@nixpkgs.nixlore.dev>
In-Reply-To: <54283@nixpkgs.nixlore.dev>
References: <54283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54283/commits/4889643c527b2efce1174b839250771bd8e62dbc
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/x11/display-managers/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/x11/display-managers/default.nix b/nixos/modules/services/x11/display-managers/default.nix
index 26b79730dd38..5bd9619abb4d 100644
--- a/nixos/modules/services/x11/display-managers/default.nix
+++ b/nixos/modules/services/x11/display-managers/default.nix
@@ -109,9 +109,8 @@ let
       ${config.systemd.package}/bin/systemctl --user start graphical-session.target
 
       # Allow the user to setup a custom session type.
-      if test -x ~/.xsession; then
-          exec ~/.xsession
-      fi
+      test -x ~/.nix-profile/bin/xsession && exec ~/.nix-profile/bin/xsession
+      test -x ~/.xsession && exec ~/.xsession
 
       if test "$1"; then
           # Run the supplied session command. Remove any double quotes with eval.
