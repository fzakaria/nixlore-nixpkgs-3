From: "commandodev" <commandodev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: installing postgis fails
Date: Sun, 27 Jul 2014 15:58:10 +0000
Message-ID: <3389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3389
X-GitHub-Login: commandodev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've changed my `configuration.nix` to add:

```
services.postgresql.extraPlugins = [ pkgs.postgis.v_1_5_1 ];
```

However when `nixos-rebuild switch` I get an error that looks like it comes from the build process of postgis.
This is the end of the build output:

```
lwgeom_pg.c:109:2: warning: function might be possible candidate for 'gnu_printf' format attribute [-Wsuggest-attribute=format]
building lwgeom_debug.o
gcc -O2 -Wall -Wmissing-prototypes -Wpointer-arith -Wdeclaration-after-statement -Wendif-labels -Wmissing-format-attribute -Wformat-security -fno-strict-aliasing -fwrapv -fexcess-precision=standard -fpic -I/nix/store/3v46pzbphaza33lbqmc4ar0zq6l4jagz-geos-3.4.2/include  -I/nix/store/hjbzw7s8wbvrf7mjjfkm1ah6fhnmyhzw-libxml2-2.9.1/include/libxml2 -I../liblwgeom -I. -I. -I/nix/store/m9dsdaxix24zsf5fs9wpi04i74dpl6rl-postgresql-9.2.8/include/server -I/nix/store/m9dsdaxix24zsf5fs9wpi04i74dpl6rl-postgresql-9.2.8/include/internal -D_GNU_SOURCE   -c -o lwgeom_debug.o lwgeom_debug.c
building lwgeom_accum.o
gcc -O2 -Wall -Wmissing-prototypes -Wpointer-arith -Wdeclaration-after-statement -Wendif-labels -Wmissing-format-attribute -Wformat-security -fno-strict-aliasing -fwrapv -fexcess-precision=standard -fpic -I/nix/store/3v46pzbphaza33lbqmc4ar0zq6l4jagz-geos-3.4.2/include  -I/nix/store/hjbzw7s8wbvrf7mjjfkm1ah6fhnmyhzw-libxml2-2.9.1/include/libxml2 -I../liblwgeom -I. -I. -I/nix/store/m9dsdaxix24zsf5fs9wpi04i74dpl6rl-postgresql-9.2.8/include/server -I/nix/store/m9dsdaxix24zsf5fs9wpi04i74dpl6rl-postgresql-9.2.8/include/internal -D_GNU_SOURCE   -c -o lwgeom_accum.o lwgeom_accum.c
lwgeom_accum.c: In function 'PGISDirectFunctionCall1':
lwgeom_accum.c:308:54: error: macro "InitFunctionCallInfoData" requires 6 arguments, but only 5 given
  InitFunctionCallInfoData(fcinfo, NULL, 1, NULL, NULL);
                                                      ^
lwgeom_accum.c:308:2: error: 'InitFunctionCallInfoData' undeclared (first use in this function)
  InitFunctionCallInfoData(fcinfo, NULL, 1, NULL, NULL);
  ^
lwgeom_accum.c:308:2: note: each undeclared identifier is reported only once for each function it appears in
make[1]: *** [lwgeom_accum.o] Error 1
make[1]: Leaving directory `/tmp/nix-build-postgis-1.5.1.drv-0/postgis-1.5.1/postgis'
make: *** [postgis] Error 2
builder for `/nix/store/21z5jhg7vdy8fnxw9xlfc9milbc8jbd9-postgis-1.5.1.drv' failed with exit code 2
cannot build derivation `/nix/store/fpsrp4pyz8b4wgv5hgl1jkw4jhd4jvry-postgresql-and-plugins-9.3.4.drv': 1 dependencies couldn't be built
cannot build derivation `/nix/store/s0409vbn8716hdwhgbmdgmwaav70q2mb-system-path.drv': 1 dependencies couldn't be built
cannot build derivation `/nix/store/hnixigpzh8rxwlcqn49wkkim08c6zkgd-nixos-14.10pre45412.7e20124.drv': 1 dependencies couldn't be built
error: build of `/nix/store/hnixigpzh8rxwlcqn49wkkim08c6zkgd-nixos-14.10pre45412.7e20124.drv' failed

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/3389
