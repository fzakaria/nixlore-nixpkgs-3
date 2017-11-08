From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [wip] meson: append new items to the original rpath
Date: Wed, 08 Nov 2017 21:08:48 +0000
Message-ID: <31228.c342960239@nixpkgs.nixlore.dev>
In-Reply-To: <31228@nixpkgs.nixlore.dev>
References: <31228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31228#issuecomment-342960239
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because shared libraries are moved to `lib/deja-dup` only at install phase (more precisely, into `pkglibdir`). Which means linker doesn't know anything about it.

https://git.launchpad.net/deja-dup/tree/deja-dup/meson.build#n39
https://git.launchpad.net/deja-dup/tree/libdeja/meson.build#n51

I'd guess this particular case can be solved by moving stuff from `lib/libdeja` back to `lib`. But it's definitely not the only program that might want to do something like this, so patching Meson is a better solution.

By the way, I can't reproduce this problem in Nixpkgs `master`. It also doesn't seem to have https://github.com/NixOS/nixpkgs/commit/8f95aef531de13e6fffc62a31b4106f745d647ec...
