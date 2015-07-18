From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/75] Use stdenv.shell instead of /bin/sh
Date: Sat, 18 Jul 2015 16:54:49 +0000
Message-ID: <8881.patch.4ed897d692a4@nixpkgs.nixlore.dev>
In-Reply-To: <8881@nixpkgs.nixlore.dev>
References: <8881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8881/commits/4ed897d692a44036934caab1d0a16142ad62a728
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/tools/selenium/remote-control/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/tools/selenium/remote-control/default.nix b/pkgs/development/tools/selenium/remote-control/default.nix
index fbe11ed2bc04..06315006aab3 100644
--- a/pkgs/development/tools/selenium/remote-control/default.nix
+++ b/pkgs/development/tools/selenium/remote-control/default.nix
@@ -20,10 +20,10 @@ in stdenv.mkDerivation {
       mv * $out/lib
       bin="$out/bin/selenium-remote-control"
       cat >> "$bin" << EOF
-      #!/bin/sh
+      #! ${stdenv.shell}
       exec ${jre}/bin/java -jar $out/lib/selenium-server-${version}/selenium-server.jar "\$@"
       EOF
-      chmod +x "$bin" 
+      chmod +x "$bin"
     '';
     */
 
@@ -41,9 +41,9 @@ in stdenv.mkDerivation {
       cp $src $out/lib/
       bin="$out/bin/selenium-remote-control"
       cat >> "$bin" << EOF
-      #!/bin/sh
+      #! ${stdenv.shell}
       exec ${jre}/bin/java -jar "$out/lib/$(basename $src)" "\$@"
       EOF
-      chmod +x "$bin" 
+      chmod +x "$bin"
     '';
 }
