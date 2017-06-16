From: "Jonathan Rudenberg" <jonathan@titanous.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kodiPlugins: fix path for shared object links
Date: Fri, 16 Jun 2017 14:52:27 +0000
Message-ID: <26653.patch.587451a475f0@nixpkgs.nixlore.dev>
In-Reply-To: <26653@nixpkgs.nixlore.dev>
References: <26653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26653/commits/587451a475f0e61fe06ee22d9efdfe7fa806b1f0
X-GitHub-Login: titanous
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Jonathan Rudenberg <jonathan@titanous.com>
---
 pkgs/applications/video/kodi/commons.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/video/kodi/commons.nix b/pkgs/applications/video/kodi/commons.nix
index 7e3446d51dbf..734229eac938 100644
--- a/pkgs/applications/video/kodi/commons.nix
+++ b/pkgs/applications/video/kodi/commons.nix
@@ -77,7 +77,7 @@ rec {
     # them. Symlinking .so, as setting LD_LIBRARY_PATH is of no use
     installPhase = let n = namespace; in ''
       make install
-      ln -s $out/lib/addons/${n}/${n}.so.${version} $out/${pluginDir}/${n}.so
+      ln -s $out/lib/addons/${n}/${n}.so.${version} $out/${pluginDir}/${n}/${n}.so.${version}
     '';
 
   };
