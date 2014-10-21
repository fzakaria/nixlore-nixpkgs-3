From: "valeriangalliat" <valeriangalliat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unable to load driver: nouveau_dri.so
Date: Tue, 21 Oct 2014 08:33:00 +0000
Message-ID: <4606.c59895333@nixpkgs.nixlore.dev>
In-Reply-To: <4606@nixpkgs.nixlore.dev>
References: <4606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4606#issuecomment-59895333
X-GitHub-Login: valeriangalliat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`/usr/lib/x86_64-linux-gnu/libffi.so.5` is a symlink to  `libffi.so.5.0.10` (which is the actual binary file).

It's well possible that there's some incompatibilites, I see `cool-old-term` Debian manual installation instructions is using the next release (Jessie) and there's seems not to be any support with Wheezy. That's why I was trying to install it with Nix BTW, to let it have its own `libc` up-to-date version and stuff, but there's maybe still a problem with the drivers.
