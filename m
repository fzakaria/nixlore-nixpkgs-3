From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] peervpn: init at 0.044
Date: Sat, 29 Oct 2016 22:50:50 +0000
Message-ID: <19971.c257120656@nixpkgs.nixlore.dev>
In-Reply-To: <19971@nixpkgs.nixlore.dev>
References: <19971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19971#issuecomment-257120656
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would do the following changes:

``` patch
diff --git a/pkgs/tools/networking/peervpn/default.nix b/pkgs/tools/networking/peervpn/default.nix
index 5461099..93ce1c3 100644
--- a/pkgs/tools/networking/peervpn/default.nix
+++ b/pkgs/tools/networking/peervpn/default.nix
@@ -2,8 +2,6 @@
 , zlib
 }:

-with stdenv.lib;
-
 stdenv.mkDerivation rec {
   major = "0";
   minor = "044";
@@ -14,25 +12,14 @@ stdenv.mkDerivation rec {
     sha256 = "14l3xlps23g9r202b385d8p9rsxrhkcmbd5fp22zz5bdjp7da0j4";
   };

-
   buildInputs = [ zlib openssl ];
+  installPhase = "install -D peervpn $out/bin/peervpn";

-  configurePhase = ''
-    substituteInPlace Makefile \
-      --replace "/usr/local/sbin" "$out/sbin"
-  '';
-
-  installPhase = ''
-    mkdir $out
-    mkdir $out/sbin
-    make install
-  '';
-
-  meta = {
-    description = "PeerVPN is a software that builds virtual ethernet networks between multiple computers.";
+  meta = with stdenv.lib; {
+    description = "An open source peer-to-peer VPN";
     homepage = https://peervpn.net;
-    license = stdenv.lib.licenses.gpl3;
-    maintainers = with stdenv.lib.maintainers; [ hce ];
-    platforms = stdenv.lib.platforms.unix;
+    license = licenses.gpl3;
+    maintainers = [ maintainers.hce ];
+    platforms = platforms.unix;
   };
 }
```
