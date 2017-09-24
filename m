From: "Stefan Siegl" <stefan.siegl@mayflower.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] v8_6_x: fix sandbox build (/usr/bin/env dependency)
Date: Sun, 24 Sep 2017 10:02:28 +0000
Message-ID: <29726.patch.6e8b89157fcb@nixpkgs.nixlore.dev>
In-Reply-To: <29726@nixpkgs.nixlore.dev>
References: <29726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29726/commits/6e8b89157fcb935400e74ff32a2cb197896c31e9
X-GitHub-Login: stesie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/v8/6_x.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/libraries/v8/6_x.nix b/pkgs/development/libraries/v8/6_x.nix
index 384c6d7d9841..dc6a559d287e 100644
--- a/pkgs/development/libraries/v8/6_x.nix
+++ b/pkgs/development/libraries/v8/6_x.nix
@@ -122,9 +122,13 @@ stdenv.mkDerivation rec {
     # disable tests
     if [ "$doCheck" = "" ]; then sed -i -e '/"test:gn_all",/d' BUILD.gn; fi
 
+    # disable sysroot usage
     chmod u+w build/config build/config/sysroot.gni
     sed -i build/config/sysroot.gni \
         -e '/use_sysroot =/ { s#\(use_sysroot =\).*#\1 false#; :a  n; /current_cpu/ { s/^/#/; ba };  }'
+
+    # patch shebangs (/usr/bin/env)
+    patchShebangs tools/dev/v8gen.py
   '';
 
   configurePhase = ''
