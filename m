From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Quoting "$vars" in xsession
Date: Wed, 26 Apr 2017 17:45:25 +0000
Message-ID: <25199.c297488452@nixpkgs.nixlore.dev>
In-Reply-To: <25199@nixpkgs.nixlore.dev>
References: <25199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25199#issuecomment-297488452
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM

 - ./nixos/tests/sddm.nix: passed
 - ./nixos/tests/gnome3-gdm.nix: failed...
 - ./nixos/tests/gnome3.nix: passed
 - ./nixos/tests/plasma5.nix: passed
 - ./nixos/tests/slim.nix: passed
 - ./nixos/tests/i3wm.nix: passed
 - ./nixos/tests/lightdm.nix: passed
 - ./nixos/tests/xfce.nix: passed




the gdm test loops over:

```
machine: must succeed: xwininfo -root -tree | sed 's/.*0x[0-9a-f]* \"\([^\"]*\)\".*/\1/; t; d'
machine# No protocol specified
machine# xwininfo: error: unable to open display ":0.0"
machine: exit status 0
```

forever. Also does this on master, and appears to do the same on 17.03
