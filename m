From: "Pascal Bach" <pascal.bach@nextrem.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uwsgi: enable plugins by default
Date: Sat, 09 Sep 2017 10:21:47 +0000
Message-ID: <29145.patch.9790a2d9cfcc@nixpkgs.nixlore.dev>
In-Reply-To: <29145@nixpkgs.nixlore.dev>
References: <29145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29145/commits/9790a2d9cfccf25ea852996c577663fc97802f8c
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Plugins are just shared libraries. Enabling all supported plugins
makes it easier to use uwsgi without needing to recompile it.
---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 33532908ceb8..654bf648222b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4698,7 +4698,7 @@ with pkgs;
   usbmuxd = callPackage ../tools/misc/usbmuxd {};
 
   uwsgi = callPackage ../servers/uwsgi {
-    plugins = [];
+    plugins = [ "cgi" "php" "python2" "python3" "rack" ];
     withPAM = stdenv.isLinux;
     withSystemd = stdenv.isLinux;
   };
