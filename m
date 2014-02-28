From: "Matthew Sackman" <matthew@rabbitmq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/17] Cosmetic.
Date: Fri, 28 Feb 2014 15:49:41 +0000
Message-ID: <1852.patch.57bea79bf5d8@nixpkgs.nixlore.dev>
In-Reply-To: <1852@nixpkgs.nixlore.dev>
References: <1852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1852/commits/57bea79bf5d86ce17fa7aaf82c6786efa513bbd8
X-GitHub-Login: msackman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/serfdom/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/serfdom/default.nix b/pkgs/servers/serfdom/default.nix
index d14a30b0dfd5..872356dab17a 100644
--- a/pkgs/servers/serfdom/default.nix
+++ b/pkgs/servers/serfdom/default.nix
@@ -62,11 +62,11 @@ let
     lib.concatStrings
       (map (desc:
             let
-              fetched = fetchgit { url    = "https://"+desc.dir+"/"+desc.name;
+              fetched = fetchgit { url = "https://"+desc.dir+"/"+desc.name;
                                    inherit (desc) rev sha256; };
             in ''
-            mkdir -p $GOPATH/src/${desc.dir}
-            ln -s ${fetched} $GOPATH/src/${desc.dir}/${desc.name}
+              mkdir -p $GOPATH/src/${desc.dir}
+              ln -s ${fetched} $GOPATH/src/${desc.dir}/${desc.name}
             '') goDeps);
 in
   stdenv.mkDerivation rec {
