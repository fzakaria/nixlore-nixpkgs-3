From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/xterm: Replace by nixos/xsession
Date: Mon, 09 Sep 2019 21:57:48 +0000
Message-ID: <68371.c529683386@nixpkgs.nixlore.dev>
In-Reply-To: <68371@nixpkgs.nixlore.dev>
References: <68371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68371#issuecomment-529683386
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe that we'll see some users enable `xserver` without enabling a particular WM or DM. In those cases the message will help steer those the right way.

Though, I think there's one difference in having a wm+xterm, compared to xterm only: user friendlyness. `xterm` doesn't allow nicely launching graphical tools, as there is no wm to resize the windows. Additionally, writing in the terminal doesn't work unless your mouse hovers it. Even if the session *only* starts a fullscreen-type wm, which has some knowledge about managing windows, it ends up being more user friendly than a raw xterm.

* * *

```
~/tmp/nixpkgs/nixpkgs $ nix path-info -hS ./result*
/nix/store/4l1dm6fm5408gzxxd7jjfil5q7dd4853-twm-1.0.10            34.7M
/nix/store/lp9hifv43iic2shsrwvg9j7512m1sdpq-matchbox-1.2          36.9M
```
