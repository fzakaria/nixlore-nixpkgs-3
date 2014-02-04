From: "Matthew Sackman" <matthew@rabbitmq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/13] Save disc space.
Date: Tue, 04 Feb 2014 14:23:49 +0000
Message-ID: <1672.patch.7621d6454c92@nixpkgs.nixlore.dev>
In-Reply-To: <1672@nixpkgs.nixlore.dev>
References: <1672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1672/commits/7621d6454c9264621d779bbd9cd2119635a108fc
X-GitHub-Login: msackman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/serfdom/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/serfdom/default.nix b/pkgs/servers/serfdom/default.nix
index c8cc4b98ef45..343060c1b813 100644
--- a/pkgs/servers/serfdom/default.nix
+++ b/pkgs/servers/serfdom/default.nix
@@ -62,7 +62,7 @@ let
     lib.concatStrings
       (map (desc:
             let
-              fetched = fetchgit { url = "https://"+desc.dir+"/"+desc.name;
+              fetched = fetchgit { url = "https://${desc.dir}/${desc.name}";
                                    inherit (desc) rev sha256; };
             in ''
               mkdir -p $GOPATH/src/${desc.dir}
@@ -98,4 +98,4 @@ in
       license = stdenv.lib.licenses.mpl20;
       platforms = stdenv.lib.platforms.linux;
     };
-  }
\ No newline at end of file
+  }
