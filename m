From: "wisut hantanong" <wizzup@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/18] substitue ccpd.service binary path
Date: Fri, 19 Jul 2019 10:12:26 +0000
Message-ID: <65069.patch.3790ace7aec1@nixpkgs.nixlore.dev>
In-Reply-To: <65069@nixpkgs.nixlore.dev>
References: <65069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65069/commits/3790ace7aec100f048a5dd4001f4f80ea3a4f055
X-GitHub-Login: wizzup
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 default.nix | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/default.nix b/default.nix
index b960bd895dee..ce54861cf569 100644
--- a/default.nix
+++ b/default.nix
@@ -33,7 +33,10 @@ stdenv.mkDerivation rec {
     tree ${doc} > $out/doc_build.log
 
     ##TODO: check how Nix's systemd works and edit `ccpd.service`
-    # Installation of the custom Arch Linux CCPD systemd service
+    ## Installation of the custom Arch Linux CCPD systemd service
+    substituteInPlace ccpd.service \
+      --replace ExecStart=/usr/bin/ccpd ExecStart=${capt}/bin/ccpd
+
     install -dm755 $out/lib/systemd/system/
     install -Dm664 ccpd.service $out/lib/systemd/system/ccpd.service
 
@@ -46,10 +49,10 @@ stdenv.mkDerivation rec {
 
     ##FIXME: how to install a ppd to cups?
     ##       capt's ppd files are in ${capt}/share/cups/model
-    install -dm755 $out/share/ppd/cupsfilters/
-    for _f in ${capt}/share/cups/model/CN*CAPT*.ppd; do
-      ln -s $_f $out/share/ppd/cupsfilters
-    done
+    # install -dm755 $out/share/ppd/cupsfilters/
+    # for _f in ${capt}/share/cups/model/CN*CAPT*.ppd; do
+    #   ln -s $_f $out/share/ppd/cupsfilters
+    # done
   '';
 }
 
