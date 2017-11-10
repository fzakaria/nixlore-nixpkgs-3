From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ibus: 1.5.16 -> 1.5.17, fix
Date: Fri, 10 Nov 2017 20:25:54 +0000
Message-ID: <31094.c343577007@nixpkgs.nixlore.dev>
In-Reply-To: <31094@nixpkgs.nixlore.dev>
References: <31094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31094#issuecomment-343577007
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now I'm getting this error:

```
 /nix/store/8yd19hm3gq4vs4hwp6s2ydhzff5cnnv5-coreutils-8.28/bin/mkdir -p '/nix/store/vmzrpb6vxjir9g51anagwbcc1vs55qvx-ibus-1.5.17/share/dbus-1/services'
 /nix/store/8yd19hm3gq4vs4hwp6s2ydhzff5cnnv5-coreutils-8.28/bin/install -c -m 644 org.freedesktop.IBus.service '/nix/store/vmzrpb6vxjir9g51anagwbcc1vs55qvx-ibus-1.5.17/share/dbus-1/services'
 /nix/store/8yd19hm3gq4vs4hwp6s2ydhzff5cnnv5-coreutils-8.28/bin/mkdir -p '/nix/store/vmzrpb6vxjir9g51anagwbcc1vs55qvx-ibus-1.5.17/share/man/man1'
 /nix/store/8yd19hm3gq4vs4hwp6s2ydhzff5cnnv5-coreutils-8.28/bin/install -c -m 644 ibus-daemon.1.gz '/nix/store/vmzrpb6vxjir9g51anagwbcc1vs55qvx-ibus-1.5.17/share/man/man1'
make[3]: Leaving directory '/build/source/bus'
make[2]: Leaving directory '/build/source/bus'
make[1]: Leaving directory '/build/source/bus'
Making install in ibus
make[1]: Entering directory '/build/source/ibus'
Making install in interface
make[2]: Entering directory '/build/source/ibus/interface'
make[3]: Entering directory '/build/source/ibus/interface'
make[3]: Nothing to be done for 'install-exec-am'.
 /nix/store/8yd19hm3gq4vs4hwp6s2ydhzff5cnnv5-coreutils-8.28/bin/mkdir -p '/nix/store/sp876rk20728sv9di7nzj0bvrv9daa8z-python3-3.6.3-env/lib/python3.6/site-packages/ibus/interface'
/nix/store/8yd19hm3gq4vs4hwp6s2ydhzff5cnnv5-coreutils-8.28/bin/mkdir: cannot create directory '/nix/store/sp876rk20728sv9di7nzj0bvrv9daa8z-python3-3.6.3-env/lib/python3.6/site-packages/ibus': Permission denied
make[3]: *** [Makefile:487: install-ibus_interfacePYTHON] Error 1
make[3]: Leaving directory '/build/source/ibus/interface'
make[2]: *** [Makefile:583: install-am] Error 2
make[2]: Leaving directory '/build/source/ibus/interface'
make[1]: *** [Makefile:685: install-recursive] Error 1
make[1]: Leaving directory '/build/source/ibus'
make: *** [Makefile:682: install-recursive] Error 1
builder for '/nix/store/82aq5swxkid5kqfndg0sskx6a3r39bhd-ibus-1.5.17.drv' failed with exit code 2
cannot build derivation '/nix/store/x9ysrnqyi5mvwvg72fynffz1m2shpcx5-ibus-with-plugins-1.5.17.drv': 1 dependencies couldn't be built
error: build of '/nix/store/x9ysrnqyi5mvwvg72fynffz1m2shpcx5-ibus-with-plugins-1.5.17.drv' failed
```
