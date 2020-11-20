From: "snicket2100" <snicket2100@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Recent dbus session changes break notifications with Dunst
Date: Fri, 20 Nov 2020 17:21:08 +0000
Message-ID: <88691.c731297074@nixpkgs.nixlore.dev>
In-Reply-To: <88691@nixpkgs.nixlore.dev>
References: <88691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88691#issuecomment-731297074
X-GitHub-Login: snicket2100
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't get it either. I think it's a regression. I can confirm it's still broken on `20.09`, at the same time it works fine on `20.03`. `dunst` used to be started by `dbus-launch` automatically in response to the first notification, but after some dbus changes the following service config packaged with `dunst`:
```
[D-BUS Service]
Name=org.freedesktop.Notifications
Exec=/nix/store/eeeee-a.b.c/bin/dunst
SystemdService=dunst.service
```

makes it only attempt to start `dunst.service` (which doesn't exist, and never existed), not defaulting to `Exec=` anymore.
