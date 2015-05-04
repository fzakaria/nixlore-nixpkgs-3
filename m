From: "obadz" <dav-github@odav.org>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_Fix_#7279_error:_attribute_=E2=80=98interpreterName?= =?utf-8?q?=E2=80=99_missing,_at_"[..]/pkgs/development/web/nodejs/build-n?= =?utf-8?q?ode-package.nix":7:16_when_doing_nix-env_-qa?=
Date: Mon, 04 May 2015 13:17:06 +0000
Message-ID: <7691.patch.68d4d012c224@nixpkgs.nixlore.dev>
In-Reply-To: <7691@nixpkgs.nixlore.dev>
References: <7691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7691/commits/68d4d012c2244eb3e8a3692048a8dbd6aff2f6bb
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/web/nodejs/build-node-package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/web/nodejs/build-node-package.nix b/pkgs/development/web/nodejs/build-node-package.nix
index 679716d33c70..49937eb27143 100644
--- a/pkgs/development/web/nodejs/build-node-package.nix
+++ b/pkgs/development/web/nodejs/build-node-package.nix
@@ -4,7 +4,7 @@
   name, version ? "", src,
 
   # by default name of nodejs interpreter e.g. "nodejs-${name}"
-  namePrefix ? nodejs.interpreterName + "-",
+  namePrefix ? (nodejs.interpreterName or "") + "-",
 
   # Node package name
   pkgName ?
