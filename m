From: "Ryan Mulligan" <ryan@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] pypolicyd-spf: consolidate version string
Date: Thu, 08 Mar 2018 05:47:38 +0000
Message-ID: <36490.patch.6bd0c7605b54@nixpkgs.nixlore.dev>
In-Reply-To: <36490@nixpkgs.nixlore.dev>
References: <36490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36490/commits/6bd0c7605b5406049454a04dff9a13b1d7d7118e
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/mail/pypolicyd-spf/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/mail/pypolicyd-spf/default.nix b/pkgs/servers/mail/pypolicyd-spf/default.nix
index d5e410a86c1f..b06e1839529d 100644
--- a/pkgs/servers/mail/pypolicyd-spf/default.nix
+++ b/pkgs/servers/mail/pypolicyd-spf/default.nix
@@ -2,11 +2,10 @@
 
 buildPythonApplication rec {
   name = "pypolicyd-spf-${version}";
-  majorVersion = "2.0";
-  version = "${majorVersion}.2";
+  version = "2.0.2";
 
   src = fetchurl {
-    url = "https://launchpad.net/pypolicyd-spf/${majorVersion}/${version}/+download/${name}.tar.gz";
+    url = "https://launchpad.net/pypolicyd-spf/${lib.versions.major version}/${version}/+download/${name}.tar.gz";
     sha256 = "1nm8y1jjgx6mxrbcxrbdnmkf8vglwp0wiw6jipzh641wb24gi76z";
   };
 
