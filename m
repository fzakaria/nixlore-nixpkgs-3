From: "matthew-piziak" <matthew-piziak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam / steam-run: make it possible / document how to override steamrt dependencies
Date: Thu, 28 Jun 2018 23:23:00 +0000
Message-ID: <32881.c401201998@nixpkgs.nixlore.dev>
In-Reply-To: <32881@nixpkgs.nixlore.dev>
References: <32881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32881#issuecomment-401201998
X-GitHub-Login: matthew-piziak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@uwap Thank you! I have installed `steam-run` and `zlib` in my `environment.systemPackages`.

However, I still get a `Missing library libz.so.1` error when I try to launch the game's executable:
```
~/.local/share/Steam/steamapps/common/Dead Cells $ steam-run bash
bash-4.4$ export LD_LIBRARY_PATH=/lib:$LD_LIBRARY_PATH
bash-4.4$ ./deadcells.sh
** ERROR ** Missing library libz.so.1
** ERROR ** Missing library libz.so.1
** ERROR ** Missing library libasound.so.2
** ERROR ** Missing library libpulse-simple.so.0
** ERROR ** Missing library libpulse.so.0
** ERROR ** Missing library libX11.so.6
** ERROR ** Missing library libXext.so.6
** ERROR ** Missing library libXcursor.so.1
** ERROR ** Missing library libXinerama.so.1
** ERROR ** Missing library libXi.so.6
** ERROR ** Missing library libXrandr.so.2
** ERROR ** Missing library libXss.so.1
** ERROR ** Missing library libXxf86vm.so.1
** ERROR ** Missing library libwayland-egl.so.1
** ERROR ** Missing library libwayland-client.so.0
** ERROR ** Missing library libwayland-cursor.so.0
** ERROR ** Missing library libxkbcommon.so.0
** ERROR ** Missing library libasound.so.2
** ERROR ** Missing library libpulse-simple.so.0
** ERROR ** Missing library libpulse.so.0
** ERROR ** Missing library libX11.so.6
** ERROR ** Missing library libXext.so.6
** ERROR ** Missing library libXcursor.so.1
** ERROR ** Missing library libXinerama.so.1
** ERROR ** Missing library libXi.so.6
** ERROR ** Missing library libXrandr.so.2
** ERROR ** Missing library libXss.so.1
** ERROR ** Missing library libXxf86vm.so.1
** ERROR ** Missing library libwayland-egl.so.1
** ERROR ** Missing library libwayland-client.so.0
** ERROR ** Missing library libwayland-cursor.so.0
** ERROR ** Missing library libxkbcommon.so.0
** ERROR ** Missing library libstdc++.so.6
** ERROR ** Missing library libz.so.1
sh: notify-send: command not found
src/module.c(272) : FATAL ERROR : Failed to load library fmt.hdll
```
