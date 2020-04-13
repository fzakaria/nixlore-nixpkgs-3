From: "asheshambasta" <asheshambasta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Dynamic libraries are not linked in ghci when using `nix-shell --run cabal new-repl`
Date: Mon, 13 Apr 2020 11:32:41 +0000
Message-ID: <56860.c612863330@nixpkgs.nixlore.dev>
In-Reply-To: <56860@nixpkgs.nixlore.dev>
References: <56860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56860#issuecomment-612863330
X-GitHub-Login: asheshambasta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is still an issue, not sure why this issue has been closed though.

Or is there a workaround for this? Does this mean tools like Dante (that rely on the repl) will also not work?

---

Minimal repro: https://github.com/asheshambasta/avahi-dbus

nix-info
```
system: "x86_64-linux", multi-user?: yes, version: nix-env (Nix) 2.3.3, channels(root): "nixos-19.09.2335.ace3bb36fed, oldpkgs-19.03.173676.d1dff0bcd9f", nixpkgs: /nix/var/nix/profiles/per-user/root/channels/nixos
```
cabal build:
```
Build profile: -w ghc-8.6.5 -O1
In order, the following will be built (use -v for more details):
 - dbus-1.2.13 (lib) (requires build)
 - avahi-dbus-0.1.0.0 (lib) (first run)
Starting     dbus-1.2.13 (lib)
Building     dbus-1.2.13 (lib)

Failed to build dbus-1.2.13.
Build log (
/home/ashesh/.cabal/logs/ghc-8.6.5/dbus-1.2.13-796952db074796370fcbec5a8301fe07c1eb770fe35b5d1f298e84d6caa7e516.log
):
Configuring library for dbus-1.2.13..
Preprocessing library for dbus-1.2.13..
Building library for dbus-1.2.13..
[ 1 of 14] Compiling DBus.Internal.Address ( lib/DBus/Internal/Address.hs, dist/build/DBus/Internal/Address.o )
[ 2 of 14] Compiling DBus.Internal.Types ( lib/DBus/Internal/Types.hs, dist/build/DBus/Internal/Types.o )
<command line>: can't load .so/.DLL for: libz.so (libz.so: cannot open shared object file: No such file or directory)
```cabal repl:

Pretty much the same output as above.
