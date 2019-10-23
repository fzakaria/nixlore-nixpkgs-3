From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: eagle package broken
Date: Wed, 23 Oct 2019 06:04:47 +0000
Message-ID: <71649.c545282524@nixpkgs.nixlore.dev>
In-Reply-To: <71649@nixpkgs.nixlore.dev>
References: <71649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71649#issuecomment-545282524
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this should fix it:

```patch
diff --git a/pkgs/applications/science/electronics/eagle/eagle.nix b/pkgs/applications/science/electronics/eagle/eagle.nix
index 7789f4cf8ba..a0eec53ce0b 100644
--- a/pkgs/applications/science/electronics/eagle/eagle.nix                                                            
+++ b/pkgs/applications/science/electronics/eagle/eagle.nix                                                            
@@ -1,4 +1,4 @@                                            
-{ stdenv, fetchurl, makeDesktopItem
+{ stdenv, fetchurl, makeDesktopItem, mkDerivation
 , libXrender, libXrandr, libXcursor, libX11, libXext, libXi, libxcb                                                   
  , libGL, glib, nss, nspr, expat, alsaLib
 , qtbase, qtdeclarative, qtsvg, qtlocation, qtwebchannel, qtwebengine                                                 
@@ -11,7 +11,7 @@ let                                      
       qtbase qtdeclarative qtsvg qtlocation qtwebchannel qtwebengine                                                  
     ];                                                    
   in                                                      
-  stdenv.mkDerivation rec {                               
+  mkDerivation rec {                                      
     pname = "eagle";                                      
     version = "9.5.0";                                    
                                                           
```
