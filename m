From: "KoviRobi" <KoviRobi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Updating plan9port
Date: Mon, 24 Sep 2018 13:52:55 +0000
Message-ID: <47067.c423982169@nixpkgs.nixlore.dev>
In-Reply-To: <47067@nixpkgs.nixlore.dev>
References: <47067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47067#issuecomment-423982169
X-GitHub-Login: KoviRobi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It builds for me too, without any problems (on NixOS), but I suspect the problem you might have is from
```
* Compiler version:
        gcc version 7.3.0 (Ubuntu 7.3.0-16ubuntu3) 
```
in your log (there is a shell file called `9c`, which might need to be patched) [unless Nix on other distributions uses the distribution's compiler]. Unsure why you have a problem with `X11/Xlib.h`, when the `default.nix` includes `libX11`. Also, if you are building fontsrv, you can probably just remove the fontsrv.patch
