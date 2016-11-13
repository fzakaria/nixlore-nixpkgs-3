From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Folder in /etc: permissions
Date: Sun, 13 Nov 2016 12:01:42 +0000
Message-ID: <20258.c260181938@nixpkgs.nixlore.dev>
In-Reply-To: <20258@nixpkgs.nixlore.dev>
References: <20258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20258#issuecomment-260181938
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Guys (don't remember who) say all the mutable stuff should be in `/var`
So patch your XMonad to do file creation in `/var/xmonad/etc`.

this should be in window manager's preStart service script. You can do chmod and chown there.

There is also a way to set ownership with `tmpfiles`, but it does work only after reboot (don't know if this is intentional) and don't know if it works with `/etc`
