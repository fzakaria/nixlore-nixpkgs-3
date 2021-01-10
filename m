From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Read-only etc
Date: Sun, 10 Jan 2021 09:37:20 +0000
Message-ID: <3192.c757446099@nixpkgs.nixlore.dev>
In-Reply-To: <3192@nixpkgs.nixlore.dev>
References: <3192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3192#issuecomment-757446099
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ah this will *not* work well, because some things expect them not to be symlinks I guess.. even bind mounts don't work with e.g. the `passwd` command, because it first creates `passwd+` and a copy of `passwd` at `passwd-`. Is there some documentation on how this works?
> Actually, writing them like this is only necessary for just a few management tools, so rebuilding shadow to point to /var/auth instead of /etc just for setuid-wrappers and maybe general PATH, while letting everything use normal shadow and get the symlinks is an option.

ah `passwd` has a `chroot` option, so it could also be wrapped to chroot into a different location in /var..
