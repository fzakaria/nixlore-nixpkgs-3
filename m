From: "Dmitriy Volkov" <wldhx@wldhx.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/sks: init script: build from .{gpg=>pgp} files
Date: Sat, 07 Sep 2019 00:38:40 +0000
Message-ID: <68238.patch.0c74beb5cb20@nixpkgs.nixlore.dev>
In-Reply-To: <68238@nixpkgs.nixlore.dev>
References: <68238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68238/commits/0c74beb5cb20157a96d1b682a6c09641aed3a065
X-GitHub-Login: wldhx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All current dumps seem to do .pgp, e.g. https://keys.niif.hu/keydump/, http://stueve.us/keydump/.
---
 nixos/modules/services/security/sks.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/security/sks.nix b/nixos/modules/services/security/sks.nix
index 1b7a2ad13980..064a6882a158 100644
--- a/nixos/modules/services/security/sks.nix
+++ b/nixos/modules/services/security/sks.nix
@@ -116,7 +116,7 @@ in {
           ${lib.optionalString (cfg.webroot != null)
             "ln -sfT \"${cfg.webroot}\" web"}
           mkdir -p dump
-          ${sksPkg}/bin/sks build dump/*.gpg -n 10 -cache 100 || true #*/
+          ${sksPkg}/bin/sks build dump/*.pgp -n 10 -cache 100 || true #*/
           ${sksPkg}/bin/sks cleandb || true
           ${sksPkg}/bin/sks pbuild -cache 20 -ptree_cache 70 || true
           # Check that both database configs are symlinks before overwriting them
