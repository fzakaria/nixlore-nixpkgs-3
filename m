From: "mimadrid" <mimadrid@ucm.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dstat: python2.72: bad interpreter: No such file
Date: Sat, 10 Dec 2016 11:35:49 +0000
Message-ID: <21041.patch.d71863bd6f89@nixpkgs.nixlore.dev>
In-Reply-To: <21041@nixpkgs.nixlore.dev>
References: <21041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21041/commits/d71863bd6f89822ada7c3f420efe5c9d653829a8
X-GitHub-Login: mimame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/dstat/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/dstat/default.nix b/pkgs/os-specific/linux/dstat/default.nix
index c8e40a4c7ac8..9979e2741cc4 100644
--- a/pkgs/os-specific/linux/dstat/default.nix
+++ b/pkgs/os-specific/linux/dstat/default.nix
@@ -14,7 +14,7 @@ stdenv.mkDerivation rec {
   pythonPath = with python2Packages; [ python-wifi ];
 
   patchPhase = ''
-    sed -i -e 's|/usr/bin/env python|${python2Packages.python.interpreter}|' \
+    sed -i -e 's|/usr/bin/env python2|${python2Packages.python.interpreter}|' \
            -e "s|/usr/share/dstat|$out/share/dstat|" dstat
   '';
 
