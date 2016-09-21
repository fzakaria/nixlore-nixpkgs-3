From: "michalrus" <michalrus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemctl --user is broken
Date: Wed, 21 Sep 2016 10:45:10 +0000
Message-ID: <15653.c248575598@nixpkgs.nixlore.dev>
In-Reply-To: <15653@nixpkgs.nixlore.dev>
References: <15653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15653#issuecomment-248575598
X-GitHub-Login: michalrus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still happens on…

```
% nixos-version
16.09beta335.7617e7e (Flounder)
% systemctl --user
Failed to list units: Process org.freedesktop.systemd1 exited with status 1
% export | grep ^XDG
XDG_CONFIG_DIRS=/home/m/.nix-profile/etc/xdg:/nix/var/nix/profiles/default/etc/xdg:/run/current-system/sw/etc/xdg
XDG_DATA_DIRS=/home/m/.nix-profile/share:/nix/var/nix/profiles/default/share:/run/current-system/sw/share
XDG_GREETER_DATA_DIR=/var/lib/lightdm-data/m
XDG_SEAT=seat0
XDG_SEAT_PATH=/org/freedesktop/DisplayManager/Seat0
XDG_SESSION_DESKTOP='none + i3'
XDG_SESSION_PATH=/org/freedesktop/DisplayManager/Session0
XDG_SESSION_TYPE=x11
XDG_VTNR=7
%
```

Please note, that `XDG_RUNTIME_DIR` is **not** exported, and it should be.
