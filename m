From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add zoom-us package: nonfree zoom.us client
Date: Wed, 08 Jun 2016 02:48:03 +0000
Message-ID: <15607.c224473393@nixpkgs.nixlore.dev>
In-Reply-To: <15607@nixpkgs.nixlore.dev>
References: <15607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15607#issuecomment-224473393
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So unfortunately it has bit-rotted, the upstream has changed. This diff makes it build:

``` diff
diff --git a/pkgs/applications/networking/instant-messengers/zoom-us/default.nix b/pkgs/applications/networking/instant-messengers/zoom-us/default.nix
index 7b30399..7f4a27c 100644
--- a/pkgs/applications/networking/instant-messengers/zoom-us/default.nix
+++ b/pkgs/applications/networking/instant-messengers/zoom-us/default.nix
@@ -27,10 +27,10 @@ stdenv.mkDerivation rec {
       platforms = stdenv.lib.platforms.linux;
     };

-    version = "2.0.49177.0430";
+    version = "2.0.52458.0531";
     src = fetchurl {
       url = "https://zoom.us/client/latest/zoom_${version}_x86_64.tar.xz";
-      sha256 = "107qjvhfxaii5pz4x1j6452822c5hwmladgilwd9icl8nk9a2c9p";
+      sha256 = "16d64pn9j27v3fnh4c9i32vpkr10q1yr26w14964n0af1mv5jf7a";
     };

     phases = [ "unpackPhase" "installPhase" ];
```
