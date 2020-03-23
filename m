From: "clojurians-org" <clojurians-org@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: buildFHSUserEnv segment fault [easy connect]
Date: Mon, 23 Mar 2020 12:47:43 +0000
Message-ID: <83208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83208
X-GitHub-Login: clojurians-org
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
i try build a deb package.
buildFHSUserEnv simple exit with segment fault without error information.

**To Reproduce**
```
[larluo@nixos-larluo:~/my-repo/my-env]$ nix-build -E "with import <nixpkgs> {}; callPackage nixpkgs/pkgs/applications/networking/remote/easy-connect  {}"

[larluo@nixos-larluo:~/my-repo/my-env]$ result/bin/easy-connect 
Segmentation fault (core dumped)

[larluo@nixos-larluo:~/my-repo/my-env]$ cat /home/larluo/my-repo/my-env/nixpkgs/pkgs/applications/networking/remote/easy-connect/default.nix                                                       
{ stdenv, dpkg, fetchurl, buildFHSUserEnv, qt5                                                                                                                                                     
}:                                                                                                                                                                                                 
                                                                                                                                                                                                   
let                                                                                                                                                                                                
  easyConnectFiles = stdenv.mkDerivation {                                                                                                                                                         
    name = "easyConnectFiles" ;                                                                                                                                                                    
    src = fetchurl {                                                                                                                                                                               
      url = http://download.sangfor.com.cn/download/product/sslvpn/pkg/linux_01/EasyConnect_x64.deb ;                                                                                              
      sha256 = "46f3fb2da61404e5f028fb6bc4eb12737a5dd75e1cef8cc3b6d502aa40a5bf4b" ;                                                                                                                
    } ;                                                                                                                                                                                            
                                                                                                                                                                                                   
    unpackCmd = "dpkg -x $src ." ;                                                                                                                                                                 
    sourceRoot = "." ;                                                                                                                                                                             
                                                                                                                                                                                                   
    nativeBuildInputs = [ qt5.wrapQtAppsHook dpkg ] ;                                                                                                                                              
                                                                                                                                                                                                   
    installPhase = ''                                                                                                                                                                              
      mkdir $out                                                                                                                                                                                   
      cp -r * $out/                                                                                                                                                                                
      chmod +x $out/usr/share/sangfor/EasyConnect/EasyConnect                                                                                                                                      
    '' ;                                                                                                                                                                                           
  } ;                                                                                                                                                                                              
in 
  buildFHSUserEnv {                                                                                                                                                                                
    name = "easy-connect" ;                                                                                                                                                                        
                                                                                                                                                                                                   
    targetPkgs = pkgs: [
      easyConnectFiles
       
      pkgs.fontconfig
      pkgs.atk
      pkgs.glib
      pkgs.gtk2
      pkgs.pango
      pkgs.gdk_pixbuf

      pkgs.cairo
      pkgs.freetype
      pkgs.dbus
      pkgs.dbus-glib
       
      pkgs.xorg.libX11
      pkgs.xorg.libxcb
      pkgs.xorg.libXi
      pkgs.xorg.libXcursor

      pkgs.xorg.libXdamage
      pkgs.xorg.libXrandr
      pkgs.xorg.libXcomposite
      pkgs.xorg.libXext
      pkgs.xorg.libXfixes
      pkgs.xorg.libXrender
      pkgs.xorg.libXtst

      pkgs.nss
      pkgs.nspr
      pkgs.alsaLib
      pkgs.cups
      pkgs.expat
    ] ;

    runScript = ''${easyConnectFiles}/usr/share/sangfor/EasyConnect/EasyConnect '' ;
  }
                                                                                                                                                                                            
```
**Expected behavior**
A clear and concise description of what you expected to happen.

**Screenshots**
If applicable, add screenshots to help explain your problem.

**Additional context**
Add any other context about the problem here.

**Metadata**
```
[larluo@nixos-larluo:~/my-repo/my-env]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.80, NixOS, 20.03pre197685.f35f0880f2c (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.1`
 - channels(larluo): `"nixpkgs-20.03beta695.b2935fbecea"`
 - nixpkgs: `/home/larluo/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/83208
