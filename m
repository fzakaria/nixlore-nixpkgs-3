From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fail if patch in "patches" does not exist
Date: Tue, 23 Sep 2014 06:29:36 +0000
Message-ID: <4175.c56480684@nixpkgs.nixlore.dev>
In-Reply-To: <4175@nixpkgs.nixlore.dev>
References: <4175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4175#issuecomment-56480684
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First you can search for the package

http://hydra.nixos.org/search?query=cmplayer

Then click on which one you want to inspect  such as http://hydra.nixos.org/job/nixos/trunk-combined/nixpkgs.cmplayer.x86_64-linux . Click on specific build such as http://hydra.nixos.org/build/14675128 . Then you can click on the buttons next to `Logfile`, such as raw: http://hydra.nixos.org/build/14675128/log/raw . In this case the log is

```
building /nix/store/50clnihkh8xwi3f65ibmphj3cvqcqycq-cmplayer-0.8.16
unpacking sources
unpacking source archive /nix/store/m7nsl0319zrysrvgjf9qcklpddi7aabr-cmplayer-0.8.16-source.tar.gz
source root is cmplayer-0.8.16
patching sources
applying patch /nix/store/8gc8ffijalm63kwpnicw9xwwlywhibav-fix-gcc48.patch
patching file src/cmplayer/stdafx.hpp
configuring
patching script interpreter paths
./configure: interpreter directive changed from "/bin/bash" to "/nix/store/mkgzispcfvqi8z65wjngkw8zdf0v15n4-bash-4.2-p47/bin/bash  "
configure flags: --prefix=/nix/store/50clnihkh8xwi3f65ibmphj3cvqcqycq-cmplayer-0.8.16 --qmake=qmake 
Checking for ffmpeg ... yes
Checking for libmpg123 ... yes
Checking for libass ... yes
Checking for dvdread ... yes
Checking for dvdnav ... yes
Checking for libbluray ... yes
Checking for icu-uc ... yes
Checking for chardet ... yes
Checking for glib ... yes
Checking for vaapi ... yes
Checking for vdpau ... yes
Checking for xcb ... yes
Checking for alsa ... yes
Checking for libquvi-0.9 ... yes

CMPlayer has been configured successfully!

building
patching script interpreter paths
./build-mpv: interpreter directive changed from "/bin/bash" to "/nix/store/mkgzispcfvqi8z65wjngkw8zdf0v15n4-bash-4.2-p47/bin/bash  "
make flags: SHELL=/nix/store/mkgzispcfvqi8z65wjngkw8zdf0v15n4-bash-4.2-p47/bin/bash    
building build/lib/libmpv.a
building build
install -d build
building build/skins
cp -r src/cmplayer/skins build
building build/imports
cp -r src/cmplayer/imports build
./build-mpv: ./waf: /usr/bin/env: bad interpreter: No such file or directory
./build-mpv: ./waf: /usr/bin/env: bad interpreter: No such file or directory
./build-mpv: ./waf: /usr/bin/env: bad interpreter: No such file or directory
./build-mpv: ./waf: /usr/bin/env: bad interpreter: No such file or directory
make: *** [build/lib/libmpv.a] Error 126
make: *** Waiting for unfinished jobs....
builder for ‘/nix/store/13ai7hn14xcw8ycj9cb2icvzx2wl867p-cmplayer-0.8.16.drv’ failed with exit code 2
```

If you add yourself to maintainers in cmplayer `meta`, Hydra can e-mail you when something happens to the package. You can also take advantage of monitor.nixos.org to see if it goes outdated or has known security vulnaribilities.

I saw some stuff about `waf` in my local build but it scrolled off. If you want to investigate this yourself (to gain experience or otherwise) then I'll leave it to you.
