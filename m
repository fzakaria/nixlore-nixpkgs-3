From: =?utf-8?q?Dominik_Xaver_H=C3=B6rl?= <hoe.dom@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] firefox: enable generation of autoconfig file (autoconfig.js)
Date: Sun, 24 Mar 2019 08:08:18 +0000
Message-ID: <58195.patch.745e659ed467@nixpkgs.nixlore.dev>
In-Reply-To: <58195@nixpkgs.nixlore.dev>
References: <58195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58195/commits/745e659ed467c3999748f50b2a48daba0e54155b
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/browsers/firefox/packages.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/networking/browsers/firefox/packages.nix b/pkgs/applications/networking/browsers/firefox/packages.nix
index 86dad192debf..4fb49e0e8f51 100644
--- a/pkgs/applications/networking/browsers/firefox/packages.nix
+++ b/pkgs/applications/networking/browsers/firefox/packages.nix
@@ -35,6 +35,7 @@ rec {
       attrPath = "firefox-unwrapped";
       versionKey = "ffversion";
     };
+    installAutoConfig = true;
   };
 
   # Do not remove. This is the last version of Firefox that supports
