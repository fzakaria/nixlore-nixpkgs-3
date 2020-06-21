From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libc: purity problems with `/bin/sh` used to implement `system(3)`
Date: Sun, 21 Jun 2020 06:57:22 +0000
Message-ID: <1424.c647087614@nixpkgs.nixlore.dev>
In-Reply-To: <1424@nixpkgs.nixlore.dev>
References: <1424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1424#issuecomment-647087614
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, this issue will probably still bite us but rarely.

One more option, I guess: sandbox could use a `/bin/sh` being a statically linked binary delegating to the `sh` mentioned in `$NIX_BIN_SH`, with build-time `stdenv`'s `sh` as the default. As it would be used only in the build sandbox, horrible setuid secuity issues with this approach are moot. And then `stdenv.mkDerivation` could make sure that `stdenv.shell` is used just by setting a variable.
