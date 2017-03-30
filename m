From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Stencyl Nix package?
Date: Thu, 30 Mar 2017 22:42:14 +0000
Message-ID: <24487.c290565823@nixpkgs.nixlore.dev>
In-Reply-To: <24487@nixpkgs.nixlore.dev>
References: <24487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24487#issuecomment-290565823
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

translated from this guide: http://community.stencyl.com/index.php/topic,32022.0.html
- boehm-gc
- libXext
- libxtst 
- libXi 
- ncurses 
- libXt 
- libXpm
- libXmu
- libXp 
- gtk2 
- atk 
- cairo 
- expat
- fontconfig
- freetype
- glib
- xorg.libICE 
- pango
- libpng
- libSM
- libX11
- libXau
- libXcursor 
- libXdmcp 
- libXfixes 
- libXinerama 
- libXrandr 
- libXrender
-  zlib 
- nss 
- nspr 
- curl 
- alsaLib

You will also need to use callPackage_i686 instead of callPackage (since 32-bit only support).
jdk8 is also in nixpkgs. Since it seems to be a proprietary package, you probably also need to set the library path manually like in this package: https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/security/gorilla-bin/default.nix#L30
