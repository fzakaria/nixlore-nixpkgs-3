From: "coretemp" <coretemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Plasma: libQt5Qml segfault at startup
Date: Thu, 21 Dec 2017 13:29:15 +0000
Message-ID: <32577.c353350883@nixpkgs.nixlore.dev>
In-Reply-To: <32577@nixpkgs.nixlore.dev>
References: <32577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32577#issuecomment-353350883
X-GitHub-Login: coretemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With this script, if I use 17.09, I can login after a reboot. When I use version 3168fcd07b79977f9c864d1fca36a241ea860f11 I am able to see a black screen with a visible mouse pointer after a reboot, but that's it (even after waiting minutes).

```
#!/bin/sh

rm -fr /home/coretemp/.cache/*/qmlcache &&
NIXPKGS=/home/coretemp/src/nixpkgs-release
VERSION=17.09 # 3168fcd07b79977f9c864d1fca36a241ea860f11 # master #17.09  # master # 17.09 # master
cd "$NIXPKGS" && 
sudo -u coretemp git checkout master && 
sudo -u coretemp git pull &&
sudo -u coretemp git checkout "$VERSION" &&
cd / && 
nixos-rebuild --show-trace -I nixpkgs=$NIXPKGS switch
```
