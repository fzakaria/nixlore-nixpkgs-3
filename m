From: "KoviRobi" <KoviRobi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add missing Plover deps
Date: Fri, 18 Oct 2019 13:16:47 +0000
Message-ID: <71335.c543739745@nixpkgs.nixlore.dev>
In-Reply-To: <71335@nixpkgs.nixlore.dev>
References: <71335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71335#issuecomment-543739745
X-GitHub-Login: KoviRobi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [x] plover.stable: add missing dbus dependency verified, it does indeed look for dbus and cannot find it.
- [x] plover.dev: add missing setuptools dependency. It is indeed a runtime dependency on setuptools, seems fine
- [ ] plover.dev: apply wrapQtApp doesn't seem to work for me, when cherry-picked onto nixpkgs-19.09 (not sure if something changed on master, will try but it probably requires me to compile stuff)
   ```
   wrapping `/nix/store/8pc09hxqw1rm7l1iqcypaza8w7ca50js-python3.6-plover-4.0.0.dev8/bin/plover'...
   /nix/store/7skkd4n1kmkl9dmql1219fqwxbjcas81-stdenv-linux/setup: line 100: wrapQtApp: command not found
   builder for '/nix/store/bbw7c8674mcsy3d5mgigx9558y7jvaii-python3.6-plover-4.0.0.dev8.drv' failed with exit code 127
   error: build of '/nix/store/bbw7c8674mcsy3d5mgigx9558y7jvaii-python3.6-plover-4.0.0.dev8.drv' failed
   ```
   Edit: Actually, that fails on ofborg so probably not just me, I guess you need qtbase?
