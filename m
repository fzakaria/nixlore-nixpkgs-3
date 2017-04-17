From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `/etc` handling (`overlayfs`, with case study on a non-NixOS Nix-based system)
Date: Mon, 17 Apr 2017 19:12:01 +0000
Message-ID: <24967.c294563200@nixpkgs.nixlore.dev>
In-Reply-To: <24967@nixpkgs.nixlore.dev>
References: <24967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24967#issuecomment-294563200
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Re:ZFS — ouch.

Why FUSE union solutions are so much more predictable and simple… But worse performance, I know.

Well, another approach is enumerating allowed uses of mutable data accessible through `/etc/` and creating symlinks for them. SSH and CUPS shouldn't be a problem. `machine-id` is DBus, after all, but there is a hope. 

`resolv.conf` and `passwd` get `rename`d into place on change, which can require annoying patching…
