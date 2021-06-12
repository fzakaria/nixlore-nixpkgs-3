From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build Qt with accessibility support
Date: Sat, 12 Jun 2021 20:33:25 +0000
Message-ID: <39499.c860105262@nixpkgs.nixlore.dev>
In-Reply-To: <39499@nixpkgs.nixlore.dev>
References: <39499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39499#issuecomment-860105262
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i added `at-spi2-core` to qtbase.nix `propagatedBuildInputs`

```Checking for atspi...
Trying source 0 (type pkgConfig) of library atspi ...
+ pkg-config --exists --silence-errors atspi-2
+ pkg-config --modversion atspi-2
> 2.40.1
+ pkg-config --libs-only-L atspi-2
> -L/nix/store/dcb3cyba5wl6qimv6vwdpbi0kg0g1nlb-glib-2.68.2/lib -L/nix/store/s6aszyzvfph06i9dcic7x6yci5qjjn10-at-spi2-core-2.40.1/lib -L/nix/store/3ywkzq38n9kfjpb84ac2qz5kfhmzjrhv-dbus-1.12.20-lib/lib
+ pkg-config --libs-only-l atspi-2
> -latspi -ldbus-1 -lglib-2.0
+ pkg-config --cflags atspi-2
> -I/nix/store/d9zs9xg86lhqjqni0v8h2ibdrjb57fn4-glib-2.68.2-dev/include/glib-2.0 -I/nix/store/dcb3cyba5wl6qimv6vwdpbi0kg0g1nlb-glib-2.68.2/lib/glib-2.0/include -I/nix/store/qab61iyr99kcny3p9jgivh581cjgm2la-at-spi2-core-2.40.1-dev/include/at-spi-2.0 -I/nix/store/gmvb8249szs44gryl92716wycrw895dy-dbus-1.12.20-dev/include/dbus-1.0 -I/nix/store/3ywkzq38n9kfjpb84ac2qz5kfhmzjrhv-dbus-1.12.20-lib/lib/dbus-1.0/include
 => source accepted.
```

vs 

```
Checking for atspi... 
Trying source 0 (type pkgConfig) of library atspi ...
+ pkg-config --exists --silence-errors atspi-2
pkg-config did not find package.
  => source produced no result.
test config.qtbase_gui.libraries.atspi FAILED
```


from https://hydra.nixos.org/build/144353470/nixlog/1

at-spi2-atk gets inherited from somewhere else since its visible in the hydra log
