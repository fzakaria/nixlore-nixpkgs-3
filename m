From: "Tobias Geerinckx-Rice" <tobias.geerinckx.rice@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sudo: support insults (but don't enable by default)
Date: Wed, 27 May 2015 00:38:33 +0000
Message-ID: <8011.patch.e708205d5ea1@nixpkgs.nixlore.dev>
In-Reply-To: <8011@nixpkgs.nixlore.dev>
References: <8011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8011/commits/e708205d5ea1fc7862543042b6cdbaf69b8e128d
X-GitHub-Login: nckx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/sudo/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/tools/security/sudo/default.nix b/pkgs/tools/security/sudo/default.nix
index b6ae48c5d833..19ca74066276 100644
--- a/pkgs/tools/security/sudo/default.nix
+++ b/pkgs/tools/security/sudo/default.nix
@@ -20,6 +20,8 @@ stdenv.mkDerivation rec {
     "--with-vardir=/var/db/sudo"
     "--with-logpath=/var/log/sudo.log"
     "--with-sendmail=${sendmailPath}"
+    "--with-all-insults"
+    "--with-insults=disabled"
   ];
 
   configureFlagsArray = [
