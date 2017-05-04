From: "Vaibhav Sagar" <vaibhav.sagar@zalora.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nginx: remove syslog module
Date: Thu, 04 May 2017 01:45:02 +0000
Message-ID: <25491.patch.d57510255696@nixpkgs.nixlore.dev>
In-Reply-To: <25491@nixpkgs.nixlore.dev>
References: <25491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25491/commits/d5751025569648a21adf3d2f0b425c85a0dffc67
X-GitHub-Login: vaibhavsagar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This module has not been required for over 2 years. See https://github.com/yaoweibin/nginx_syslog_patch/issues/15
---
 pkgs/servers/http/nginx/modules.nix | 12 ------------
 1 file changed, 12 deletions(-)

diff --git a/pkgs/servers/http/nginx/modules.nix b/pkgs/servers/http/nginx/modules.nix
index 9626045500b7..02786cd19d10 100644
--- a/pkgs/servers/http/nginx/modules.nix
+++ b/pkgs/servers/http/nginx/modules.nix
@@ -30,18 +30,6 @@
     inputs = [ pkgs.expat ];
   };
 
-  syslog = rec {
-    src = fetchFromGitHub {
-      owner = "yaoweibin";
-      repo = "nginx_syslog_patch";
-      rev = "3ca5ba65541637f74467038aa032e2586321d0cb";
-      sha256 = "0y8dxkx8m1jw4v5zsvw1gfah9vh3ryq0hfmrcbjzcmwp5b5lb1i8";
-    };
-    preConfigure = ''
-      patch -p1 < "${src}/syslog-1.7.0.patch"
-    '';
-  };
-
   moreheaders = {
     src = fetchFromGitHub {
       owner = "openresty";
