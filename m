From: "Mitsuhiro Nakamura" <m.nacamura@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dropbox: fix missing libgcc_s.so required by pthread_cancel
Date: Tue, 05 Jun 2018 15:41:14 +0000
Message-ID: <41487.patch.d9732b172b30@nixpkgs.nixlore.dev>
In-Reply-To: <41487@nixpkgs.nixlore.dev>
References: <41487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41487/commits/d9732b172b308d9772c779cc9409bd31a695494b
X-GitHub-Login: mnacamura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/dropbox/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/applications/networking/dropbox/default.nix b/pkgs/applications/networking/dropbox/default.nix
index 2d364450677a..6cf5552ef75a 100644
--- a/pkgs/applications/networking/dropbox/default.nix
+++ b/pkgs/applications/networking/dropbox/default.nix
@@ -45,6 +45,9 @@ buildFHSUserEnv {
   '';
 
   runScript = writeScript "install-and-start-dropbox" ''
+    # Fix for "libgcc_s.so.1 must be installed for pthread_cancel to work"
+    export NIX_LDFLAGS="-lgcc_s"
+
     export BROWSER=firefox
 
     set -e
