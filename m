From: "kiprasmel" <kiprasmel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: seahorse: couldn't add keyring - no such secret collection at path: /
Date: Fri, 09 Aug 2019 22:27:09 +0000
Message-ID: <14966.c520083836@nixpkgs.nixlore.dev>
In-Reply-To: <14966@nixpkgs.nixlore.dev>
References: <14966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14966#issuecomment-520083836
X-GitHub-Login: kiprasmel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For anyone still having this issue:
I've found a fix @ https://unix.stackexchange.com/a/295652 , originally from https://bbs.archlinux.org/viewtopic.php?id=231006

TL;DR:

`~/.xinitrc`

```sh
mkdir -p "$HOME"/.local/share/keyrings
source /etc/X11/xinit/xinitrc.d/50-systemd-user.sh
```

Re-login might be required (or just `source /etc/X11/xinit/xinitrc.d/50-systemd-user.sh` and then re-launch `seahorse`)
