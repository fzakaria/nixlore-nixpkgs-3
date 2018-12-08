From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37: remove references to openssl-dev
Date: Sat, 08 Dec 2018 15:56:12 +0000
Message-ID: <51724.c445468992@nixpkgs.nixlore.dev>
In-Reply-To: <51724@nixpkgs.nixlore.dev>
References: <51724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51724#issuecomment-445468992
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for this.

For future reference, this is what I gathered from the config module:
```sh
$ grep -r /nix/store .
./Makefile:INSTALL=     /nix/store/p7amxbz98hxq3siip059qivnincn1mm3-coreutils-8.30/bin/install -c
./Makefile:MKDIR_P=     /nix/store/p7amxbz98hxq3siip059qivnincn1mm3-coreutils-8.30/bin/mkdir -p
./Makefile:prefix=              /nix/store/y78kh4c49qz3m8al5mmxqxanncfs4x0h-python3-3.7.1
./Makefile:CONFIG_ARGS=  '--prefix=/nix/store/y78kh4c49qz3m8al5mmxqxanncfs4x0h-python3-3.7.1' '--enable-shared' '--with-threads' '--without-ensurepip' '--with-system-expat' '--with-system-ffi' '--with-openssl=/nix/store/w70ksa7qjl493p30gnwl03jkambn2gcn-openssl-1.0.2p-dev' 'CC=gcc' 'LDFLAGS=         ' 'LIBS=-lcrypt -lncurses' 'CPPFLAGS=
```
which seems safe to nuke.

The _sysconfig_data module is similar, with stuff like

```
 'CONFIG_ARGS': "'--prefix=/nix/store/y78kh4c49qz3m8al5mmxqxanncfs4x0h-python3-3.7.1' "
                "'--enable-shared' '--with-threads' '--without-ensurepip' "
                "'--with-system-expat' '--with-system-ffi' "
                "'--with-openssl=/nix/store/w70ksa7qjl493p30gnwl03jkambn2gcn-openssl-1.0.2p-dev' "
```

but it also contains stuff pertaining to the python install which maybe shouldn't be nuked, such as
```
 'CONFINCLUDEDIR': '/nix/store/y78kh4c49qz3m8al5mmxqxanncfs4x0h-python3-3.7.1/include',
 'BINDIR': '/nix/store/y78kh4c49qz3m8al5mmxqxanncfs4x0h-python3-3.7.1/bin',
```

Then again I'm not too familiar with how this stuff is actually being used elsewhere.
