From: "mroi" <mroi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Darwin: cross compilation of glibc fails
Date: Tue, 25 Feb 2020 10:57:32 +0000
Message-ID: <80754.c590809137@nixpkgs.nixlore.dev>
In-Reply-To: <80754@nixpkgs.nixlore.dev>
References: <80754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80754#issuecomment-590809137
X-GitHub-Login: mroi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we have to separate between binaries being hosted on the local platform, but targetting the cross platform and those already intended to run on the cross platform.

The Linux linker `i686-linux-ld` falls into the first category. It creates Linux executables, but runs on macOS. It is linked like this:

```
Michael@edr06939:~ > otool -L /nix/store/jrdxi1lcngimljm7xy101d6i9hgr7373-i686-linux-binutils-2.31.1/bin/i686-linux-ld
/nix/store/jrdxi1lcngimljm7xy101d6i9hgr7373-i686-linux-binutils-2.31.1/bin/i686-linux-ld:
	/nix/store/jrdxi1lcngimljm7xy101d6i9hgr7373-i686-linux-binutils-2.31.1/x86_64-apple-darwin/i686-linux/lib/libbfd-2.31.1.dylib (compatibility version 0.0.0, current version 0.0.0)
	/nix/store/fxvxl64g1b336ayhzsrqdcv541zpb6lx-Libsystem-osx-10.12.6/lib/libSystem.B.dylib (compatibility version 1.0.0, current version 1226.10.1)
	/nix/store/ww5azqlhhp064brjqi7k2c6s30qsi0bg-zlib-1.2.11/lib/libz.dylib (compatibility version 1.0.0, current version 1.2.11)
	/nix/store/rb3m0xyx1l1jg2bl837w11jhm6ax1yrs-gettext-0.20.1/lib/libintl.8.dylib (compatibility version 10.0.0, current version 10.6.0)
```

`glibc` would fall in the second category. To build `glibc`, the Linux linker is invoked with macOS-specific linker flags from `NIX_LDFLAGS`, which it does not understand. Therefore, `glibc` fails in the configure step.
