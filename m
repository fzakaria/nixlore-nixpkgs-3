From: "svenkeidel" <svenkeidel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The dbus pkg-config file points to a missing directory
Date: Sun, 01 Feb 2015 09:56:15 +0000
Message-ID: <6086.c72358559@nixpkgs.nixlore.dev>
In-Reply-To: <6086@nixpkgs.nixlore.dev>
References: <6086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6086#issuecomment-72358559
X-GitHub-Login: svenkeidel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`dbus-libs` seems to contain the header files.

``` shell
> find /nix/store -name 'dbus.h'
/nix/store/h305n9pzll1pzmyn3ddf5j0x391flmdw-dbus-libs-1.8.4/include/dbus-1.0/dbus/dbus.h
/nix/store/wc9z7i8c01jzrxfd3lfdh1acqf4j26ks-dbus-libs-1.8.6/include/dbus-1.0/dbus/dbus.h
/nix/store/czi54vgrq13hkgwqgplrgazm7s3jjf0p-dbus-libs-1.8.6/include/dbus-1.0/dbus/dbus.h
/nix/store/m2zwqdrbwmckn6yxa8xn8j30spvrikg5-dbus-libs-1.8.6/include/dbus-1.0/dbus/dbus.h
/nix/store/9icwpy84zwnha99pnwjgi10scri982nw-dbus-libs-1.8.10/include/dbus-1.0/dbus/dbus.h
/nix/store/w7amygkccv5wl8siaw02ycv8h1djn2ri-dbus-libs-1.8.10/include/dbus-1.0/dbus/dbus.h
/nix/store/0kr6kjcvnvipbbr74l20amcwchbk6zxb-dbus-libs-1.8.10/include/dbus-1.0/dbus/dbus.h
/nix/store/riqcvv0r5zqz9x04h8cyihnycwasm4na-dbus-libs-1.8.12/include/dbus-1.0/dbus/dbus.h
/nix/store/2ds6plmk641j48khcw4i7ys9k95w3zc6-dbus-libs-1.8.12/include/dbus-1.0/dbus/dbus.h
/nix/store/lnpz29inqp7fn4pra8r4d75xp9sllxax-dbus-libs-1.8.12/include/dbus-1.0/dbus/dbus.h
/nix/store/85iqs6iwv5wc49rbs5shcj2mikdnraix-dbus-libs-1.8.12/include/dbus-1.0/dbus/dbus.h
/nix/store/nia342bpibkhklch2mvm2w4pq0a54d5d-dbus-libs-1.8.12/include/dbus-1.0/dbus/dbus.h
/nix/store/p264m3p92v87d5rkdd3jf3s6kpwcnjmd-dbus-libs-1.8.12/include/dbus-1.0/dbus/dbus.h
```

 I tried the test command with `dbus_libs` instead of `dbus`, but got the same result.

``` shell
> nix-shell ~/nixpkgs -p dbus_libs -p pkgconfig --command 'pkg-config --cflags dbus-1'
-I/nix/store/qa5hh3mfca7cmqzwy9psg2k7pibkg5sx-dbus-tools-1.8.12/include/dbus-1.0
-I/nix/store/qa5hh3mfca7cmqzwy9psg2k7pibkg5sx-dbus-tools-1.8.12/lib/dbus-1.0/include
```
