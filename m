From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Upstream sessions
Date: Tue, 24 Jul 2018 15:56:30 +0000
Message-ID: <43992.c407458240@nixpkgs.nixlore.dev>
In-Reply-To: <43992@nixpkgs.nixlore.dev>
References: <43992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43992#issuecomment-407458240
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I think I have something that could work okay. Tested in a VM that both Plasma5 and Gnome Shell launched correctly in LightDM, SDDM and GDM:

https://github.com/hedning/nixpkgs/commit/af8b14420d99f8c0d9a1fe1b2b07552d66224770: 
```
nixos/displayManager: Make it possible to use upstream sessions

We separate `xsession` into two parts, `xsessionWrapper` and `xsession`.
`xsessionWrapper` sets up the correct environment and then lauches the session's
Exec command (from the .desktop file).

`xsession` the _only_ handles launching desktop-managers/window-managers defined
through `services.xserver.desktopManager.session`.
```
and 

https://github.com/hedning/nixpkgs/commit/f6ab354cf0a220a662c4300c87597159e17eebe3:
```
nixos/gdm: Use common xsessionWrapper
```
