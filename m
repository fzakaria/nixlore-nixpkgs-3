From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fix push commit 18dba0d052c0c60276ef4b21fa5d017edfb35116
Date: Thu, 24 Aug 2017 18:08:46 +0000
Message-ID: <28545.patch.464be5ffe09d@nixpkgs.nixlore.dev>
In-Reply-To: <28545@nixpkgs.nixlore.dev>
References: <28545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28545/commits/464be5ffe09d2e414630d6e94977ce764f8c9bf2
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 10 ----------
 1 file changed, 10 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d105d0b529e2..1d75dbc28b5c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11273,16 +11273,6 @@ with pkgs;
     modules = [ nginxModules.rtmp nginxModules.dav nginxModules.moreheaders nginxModules.shibboleth ];
   };
 
-  nginxStableModSecurity-beta = callPackage ../servers/http/nginx/stable.nix {
-    modules = [ nginxModules.rtmp nginxModules.dav nginxModules.moreheaders modsecurity-beta ];
-  };
-
-  nginxMainlineModSecurity-beta = callPackage ../servers/http/nginx/mainline.nix {
-    modules = [ nginxModules.rtmp nginxModules.dav nginxModules.moreheaders modsecurity-beta ];
-  };
-
-  libmodsecurity = callPackage ../tools/security/libmodsecurity { };
-
   ngircd = callPackage ../servers/irc/ngircd { };
 
   nix-binary-cache = callPackage ../servers/http/nix-binary-cache {};
