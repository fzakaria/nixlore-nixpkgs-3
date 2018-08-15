From: "mnacamura" <mnacamura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: LightDM: No such interface 'org.freedesktop.DisplayManager.AccountsService'
Date: Wed, 15 Aug 2018 16:39:04 +0000
Message-ID: <45059.c413256717@nixpkgs.nixlore.dev>
In-Reply-To: <45059@nixpkgs.nixlore.dev>
References: <45059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45059#issuecomment-413256717
X-GitHub-Login: mnacamura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah I see. So, the `configDir` is put in `/etc`:
https://github.com/NixOS/nixpkgs/blob/cc288eef072c5feb6dd74740799a1349ef8fa58e/nixos/modules/services/system/dbus.nix#L69-L72

I examined `/etc/dbus-1/*.conf`:
```
% ls /etc/dbus-1/
session.conf  system.conf

% cat /etc/dbus-1/* | perl -pe 's/(\/?<\w+>)/\n$1/g' | grep -i lightdm
<servicedir>/nix/store/sx3mcl8cb2rk18imz9x740fixpvk4zkn-lightdm-1.26.0/share/dbus-1/services</servicedir>
<includedir>/nix/store/sx3mcl8cb2rk18imz9x740fixpvk4zkn-lightdm-1.26.0/etc/dbus-1/session.d</includedir>
<servicedir>/nix/store/sx3mcl8cb2rk18imz9x740fixpvk4zkn-lightdm-1.26.0/share/dbus-1/system-services</servicedir>
<includedir>/nix/store/sx3mcl8cb2rk18imz9x740fixpvk4zkn-lightdm-1.26.0/etc/dbus-1/system.d</includedir>
<includedir>/nix/store/sx3mcl8cb2rk18imz9x740fixpvk4zkn-lightdm-1.26.0/share/dbus-1/system.d</includedir>
```
<s>I guess lightdm 's `$out/share/dbus-1/interfaces` should also be included in these paths?</s>
No. The interface file has .xml extension. It is not a config file.
