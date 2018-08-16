From: "mnacamura" <mnacamura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: LightDM: No such interface 'org.freedesktop.DisplayManager.AccountsService'
Date: Thu, 16 Aug 2018 04:48:50 +0000
Message-ID: <45059.c413425006@nixpkgs.nixlore.dev>
In-Reply-To: <45059@nixpkgs.nixlore.dev>
References: <45059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45059#issuecomment-413425006
X-GitHub-Login: mnacamura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for suggestion. I tried this:
```
    environment.pathsToLink = [ "/share/accountsservice" ];
    environment.systemPackages = [ pkgs.lightdm ];
```
Apparently the interface file appears,
```
readlink -f /run/current-system/sw/share/accountsservice/interfaces/org.freedesktop.DisplayManager.AccountsService.xml 
/nix/store/sx3mcl8cb2rk18imz9x740fixpvk4zkn-lightdm-1.26.0/share/dbus-1/interfaces/org.freedesktop.DisplayManager.AccountsService.xml
```
but I still see the error.
