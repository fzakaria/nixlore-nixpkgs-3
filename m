From: "geistesk" <github.jyf300hj@0x21.biz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] electrum: remove withPlugins-flag
Date: Fri, 13 Oct 2017 12:43:24 +0000
Message-ID: <30387.patch.4529943be9ec@nixpkgs.nixlore.dev>
In-Reply-To: <30387@nixpkgs.nixlore.dev>
References: <30387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30387/commits/4529943be9ec51d879cb68239b249f26f2dd1305
X-GitHub-Login: oxzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/electrum/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/misc/electrum/default.nix b/pkgs/applications/misc/electrum/default.nix
index f938e6746372..52836c3cbf5d 100644
--- a/pkgs/applications/misc/electrum/default.nix
+++ b/pkgs/applications/misc/electrum/default.nix
@@ -1,6 +1,5 @@
 { stdenv, fetchurl, python2Packages,
-  withPlugins ? true,
-  plugins
+  plugins ? []
 }:
 
 python2Packages.buildPythonApplication rec {
@@ -26,7 +25,7 @@ python2Packages.buildPythonApplication rec {
     qrcode
     requests
     tlslite
-  ] ++ stdenv.lib.optional withPlugins plugins;
+  ] ++ plugins;
 
   preBuild = ''
     sed -i 's,usr_share = .*,usr_share = "'$out'/share",g' setup.py
