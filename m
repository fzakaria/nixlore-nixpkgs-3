From: "coretemp" <coretemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zoom is broken in master
Date: Wed, 11 Jul 2018 08:15:56 +0000
Message-ID: <40776.c404084542@nixpkgs.nixlore.dev>
In-Reply-To: <40776@nixpkgs.nixlore.dev>
References: <40776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40776#issuecomment-404084542
X-GitHub-Login: coretemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Based on @danbst's suggestion the following should allow everyone on Linux to run the latest Zoom on 18.03 (and presumably future versions) without any modifications.
```
#!/bin/sh
# save in a file called zoom in e.g. ~/bin

# possibly change of remove these next three lines depending on your system
driver=uvcvideo
sudo rmmod "$driver"
sudo modprobe "$driver" &&

nix-env -i $(nix-build -E 'let pkgs = (import <nixpkgs> {config = {allowUnfree = true;};}); in with pkgs; zoom-us.overrideAttrs (sup: { src = (import (builtins.fetchTarball "https://github.com/NixOS/nixpkgs/archive/master.tar.gz") {}).zoom-us.src;})') &&
"${HOME}"/.nix-profile/bin/zoom-us
```
