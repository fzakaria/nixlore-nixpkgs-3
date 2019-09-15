From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Gnome 3.34
Date: Sun, 15 Sep 2019 21:06:40 +0000
Message-ID: <68608.c531599364@nixpkgs.nixlore.dev>
In-Reply-To: <68608@nixpkgs.nixlore.dev>
References: <68608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68608#issuecomment-531599364
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's easy to enable and works OK, but it looks like there's some environment trobles (eg. I'm getting the wrong fonts/theme etc.)

Is it possible you could try with the commits from https://github.com/NixOS/nixpkgs/pull/68492 @hedning?

About realtime scheduling https://github.com/NixOS/nixpkgs/issues/68318#issuecomment-531546645: i believe what you've suggested there is https://github.com/NixOS/nixpkgs/pull/68608:/commits/20d87c44d9db4f9ed37d948a43d71ed8d4c9c2af?
It's the same sort of thing I did for gnome-keyring
* https://github.com/NixOS/nixpkgs/commit/2d6247a41477513d47cdec0e268c62296e1bb931

And the situation with GDM and rebuild switch.
The upstream unit appears to have
```
Conflicts=getty@tty1.service # number varies as to what's configured at buildtime
After=getty@tty1.service
```
Relevant?
