From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/75] Use stdenv.shell instead of /bin/sh
Date: Sat, 18 Jul 2015 16:54:33 +0000
Message-ID: <8881.patch.4635a3e225ac@nixpkgs.nixlore.dev>
In-Reply-To: <8881@nixpkgs.nixlore.dev>
References: <8881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8881/commits/4635a3e225ac58262df260ee8cd8877cb0b9b1e7
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/my-env/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/misc/my-env/default.nix b/pkgs/misc/my-env/default.nix
index ce7813b237cb..77b2d65c4f35 100644
--- a/pkgs/misc/my-env/default.nix
+++ b/pkgs/misc/my-env/default.nix
@@ -148,7 +148,8 @@ mkDerivation {
 
     mkdir -p $out/bin
     sed -e 's,@shell@,${shell},' -e s,@myenvpath@,$out/dev-envs/${name}, \
-      -e 's,@name@,${name},' ${./loadenv.sh} > $out/bin/load-env-${name}
+      -e 's,@name@,${name},' -e 's,^\#\!/bin/sh,\#\!${stdenv.shell},' \
+      ${./loadenv.sh} > $out/bin/load-env-${name}
     chmod +x $out/bin/load-env-${name}
   '';
 }
