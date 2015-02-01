From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The dbus pkg-config file points to a missing directory
Date: Sun, 01 Feb 2015 10:08:00 +0000
Message-ID: <6086.c72358863@nixpkgs.nixlore.dev>
In-Reply-To: <6086@nixpkgs.nixlore.dev>
References: <6086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6086#issuecomment-72358863
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@svenkeidel: dbus-tools isn't supposed to do anything with dbus includes. That's provided by dbus-libs. On master:

```
$ nix-shell --pure -p dbus -p pkgconfig --command 'pkg-config --cflags dbus-1'
-I/nix/store/m2zwqdrbwmckn6yxa8xn8j30spvrikg5-dbus-libs-1.8.6/include/dbus-1.0 -I/nix/store/m2zwqdrbwmckn6yxa8xn8j30spvrikg5-dbus-libs-1.8.6/lib/dbus-1.0/include
```
