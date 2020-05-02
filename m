From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Startx displayManager doesn't pass xserverArgs to X
Date: Sat, 02 May 2020 13:26:35 +0000
Message-ID: <80198.c622953569@nixpkgs.nixlore.dev>
In-Reply-To: <80198@nixpkgs.nixlore.dev>
References: <80198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80198#issuecomment-622953569
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  I don't expect them to be embedded in the file `$(which startx)`

They wouldn't be, the issue here is that Nixpkgs's xinit doesn't provide a system xserverrc which the system could use to set the system-wide xserver args.

`/etc/X11/xinit/xserverrc` exists on any normal distro but for us it's `/nix/store/$hash-xinit-$ver/etc/X11/xinit/xserverrc` which isn't particularly mutable and doesn't even exist by default.

This has nothing to do with the startx script.

> that's the whole point of using this "display manager" - you handle it your self

If `$HOME/.xserverrc` exists, it preceeds any system-wide config (just like `$HOME/.xinitrc`); if you have a custom xserverrc to handle xserver args, nothing changes for you.
