From: "cx405" <cx405@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] Move to libglvnd for OpenGL
Date: Mon, 05 Nov 2018 14:39:50 +0000
Message-ID: <37369.c435898229@nixpkgs.nixlore.dev>
In-Reply-To: <37369@nixpkgs.nixlore.dev>
References: <37369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37369#issuecomment-435898229
X-GitHub-Login: cx405
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 Looks like it just tries to locate the library that isn't there:
```
      2630:     file=libGL.so.1 [0];  needed by /nix/store/a1jmb86qk6fj3zvdmixhpwxlv1phliw6-openarena-0.8.8/openarena-0.8.8/openarena.x86_64 [0]
      2630:     find library=libGL.so.1 [0]; searching
      2630:      search path=/nix/store/833lmkfczmbzmxfnvhb00bl0kmb9yly3-SDL-1.2.15/lib:/nix/store/8fz98xhlk563kgsvmvihyj8m6i22pcc7-libogg-1.3.3/lib/tls/x86_64/x86_64:/nix/store/8fz98xhlk563kgsvmvihyj8m6i22pcc7-libogg-1.3.3/lib/tls/x86_64:/nix/store/8fz98xhlk563kgsvmvihyj8m6i22pcc7-libogg-1.3.3/lib/tls/x86_64:/nix/store/8fz98xhlk563kgsvmvihyj8m6i22pcc7-libogg-1.3.3/lib/tls:/nix/store/8fz98xhlk563kgsvmvihyj8m6i22pcc7-libogg-1.3.3/lib/x86_64/x86_64:/nix/store/8fz98xhlk563kgsvmvihyj8m6i22pcc7-libogg-1.3.3/lib/x86_64:/nix/store/8fz98xhlk563kgsvmvihyj8m6i22pcc7-libogg-1.3.3/lib/x86_64:/nix/store/8fz98xhlk563kgsvmvihyj8m6i22pcc7-libogg-1.3.3/lib:/nix/store/fw6kv6w6fjh5q7pmnr470pkp93ds13hb-libvorbis-1.3.6/lib/tls/x86_64/x86_64:/nix/store/fw6kv6w6fjh5q7pmnr470pkp93ds13hb-libvorbis-1.3.6/lib/tls/x86_64:/nix/store/fw6kv6w6fjh5q7pmnr470pkp93ds13hb-libvorbis-1.3.6/lib/tls/x86_64:/nix/store/fw6kv6w6fjh5q7pmnr470pkp93ds13hb-libvorbis-1.3.6/lib/tls:/nix/store/fw6kv6w6fjh5q7pmnr470pkp93ds13hb-libvorbis-1.3.6/lib/x86_64/x86_64:/nix/store/fw6kv6w6fjh5q7pmnr470pkp93ds13hb-libvorbis-1.3.6/lib/x86_64:/nix/store/fw6kv6w6fjh5q7pmnr470pkp93ds13hb-libvorbis-1.3.6/lib/x86_64:/nix/store/fw6kv6w6fjh5q7pmnr470pkp93ds13hb-libvorbis-1.3.6/lib:/nix/store/9c9vryq51hlw0jr8ddk2yk1qvkaq0vl2-curl-7.61.0/lib/tls/x86_64/x86_64:/nix/store/9c9vryq51hlw0jr8ddk2yk1qvkaq0vl2-curl-7.61.0/lib/tls/x86_64:/nix/store/9c9vryq51hlw0jr8ddk2yk1qvkaq0vl2-curl-7.61.0/lib/tls/x86_64:/nix/store/9c9vryq51hlw0jr8ddk2yk1qvkaq0vl2-curl-7.61.0/lib/tls:/nix/store/9c9vryq51hlw0jr8ddk2yk1qvkaq0vl2-curl-7.61.0/lib/x86_64/x86_64:/nix/store/9c9vryq51hlw0jr8ddk2yk1qvkaq0vl2-curl-7.61.0/lib/x86_64:/nix/store/9c9vryq51hlw0jr8ddk2yk1qvkaq0vl2-curl-7.61.0/lib/x86_64:/nix/store/9c9vryq51hlw0jr8ddk2yk1qvkaq0vl2-curl-7.61.0/lib:/nix/store/mb471p2iqq73lfz9z41p7gbszpa3rk9r-sane-config/lib/sane/tls/x86_64/x86_64:/nix/store/mb471p2iqq73lfz9z41p7gbszpa3rk9r-sane-config/lib/sane/tls/x86_64:/nix/store/mb471p2iqq73lfz9z41p7gbszpa3rk9r-sane-config/lib/sane/tls/x86_64:/nix/store/mb471p2iqq73lfz9z41p7gbszpa3rk9r-sane-config/lib/sane/tls:/nix/store/mb471p2iqq73lfz9z41p7gbszpa3rk9r-sane-config/lib/sane/x86_64/x86_64:/nix/store/mb471p2iqq73lfz9z41p7gbszpa3rk9r-sane-config/lib/sane/x86_64:/nix/store/mb471p2iqq73lfz9z41p7gbszpa3rk9r-sane-config/lib/sane/x86_64:/nix/store/mb471p2iqq73lfz9z41p7gbszpa3rk9r-sane-config/lib/sane:/run/opengl-driver/lib/tls/x86_64/x86_64:/run/opengl-driver/lib/tls/x86_64:/run/opengl-driver/lib/tls/x86_64:/run/opengl-driver/lib/tls:/run/opengl-driver/lib/x86_64/x86_64:/run/opengl-driver/lib/x86_64:/run/opengl-driver/lib/x86_64:/run/opengl-driver/lib:/run/opengl-driver-32/lib/tls/x86_64/x86_64:/run/opengl-driver-32/lib/tls/x86_64:/run/opengl-driver-32/lib/tls/x86_64:/run/opengl-driver-32/lib/tls:/run/opengl-driver-32/lib/x86_64/x86_64:/run/opengl-driver-32/lib/x86_64:/run/opengl-driver-32/lib/x86_64:/run/opengl-driver-32/lib(LD_LIBRARY_PATH)
      2630:       trying file=/nix/store/833lmkfczmbzmxfnvhb00bl0kmb9yly3-SDL-1.2.15/lib/libGL.so.1
      2630:       trying file=/nix/store/8fz98xhlk563kgsvmvihyj8m6i22pcc7-libogg-1.3.3/lib/tls/x86_64/x86_64/libGL.so.1
      2630:       trying file=/nix/store/8fz98xhlk563kgsvmvihyj8m6i22pcc7-libogg-1.3.3/lib/tls/x86_64/libGL.so.1
      2630:       trying file=/nix/store/8fz98xhlk563kgsvmvihyj8m6i22pcc7-libogg-1.3.3/lib/tls/x86_64/libGL.so.1
      2630:       trying file=/nix/store/8fz98xhlk563kgsvmvihyj8m6i22pcc7-libogg-1.3.3/lib/tls/libGL.so.1
      2630:       trying file=/nix/store/8fz98xhlk563kgsvmvihyj8m6i22pcc7-libogg-1.3.3/lib/x86_64/x86_64/libGL.so.1
      2630:       trying file=/nix/store/8fz98xhlk563kgsvmvihyj8m6i22pcc7-libogg-1.3.3/lib/x86_64/libGL.so.1
      2630:       trying file=/nix/store/8fz98xhlk563kgsvmvihyj8m6i22pcc7-libogg-1.3.3/lib/x86_64/libGL.so.1
      2630:       trying file=/nix/store/8fz98xhlk563kgsvmvihyj8m6i22pcc7-libogg-1.3.3/lib/libGL.so.1
      2630:       trying file=/nix/store/fw6kv6w6fjh5q7pmnr470pkp93ds13hb-libvorbis-1.3.6/lib/tls/x86_64/x86_64/libGL.so.1
      2630:       trying file=/nix/store/fw6kv6w6fjh5q7pmnr470pkp93ds13hb-libvorbis-1.3.6/lib/tls/x86_64/libGL.so.1
      2630:       trying file=/nix/store/fw6kv6w6fjh5q7pmnr470pkp93ds13hb-libvorbis-1.3.6/lib/tls/x86_64/libGL.so.1
      2630:       trying file=/nix/store/fw6kv6w6fjh5q7pmnr470pkp93ds13hb-libvorbis-1.3.6/lib/tls/libGL.so.1
      2630:       trying file=/nix/store/fw6kv6w6fjh5q7pmnr470pkp93ds13hb-libvorbis-1.3.6/lib/x86_64/x86_64/libGL.so.1
      2630:       trying file=/nix/store/fw6kv6w6fjh5q7pmnr470pkp93ds13hb-libvorbis-1.3.6/lib/x86_64/libGL.so.1
      2630:       trying file=/nix/store/fw6kv6w6fjh5q7pmnr470pkp93ds13hb-libvorbis-1.3.6/lib/x86_64/libGL.so.1
      2630:       trying file=/nix/store/fw6kv6w6fjh5q7pmnr470pkp93ds13hb-libvorbis-1.3.6/lib/libGL.so.1
      2630:       trying file=/nix/store/9c9vryq51hlw0jr8ddk2yk1qvkaq0vl2-curl-7.61.0/lib/tls/x86_64/x86_64/libGL.so.1
      2630:       trying file=/nix/store/9c9vryq51hlw0jr8ddk2yk1qvkaq0vl2-curl-7.61.0/lib/tls/x86_64/libGL.so.1
      2630:       trying file=/nix/store/9c9vryq51hlw0jr8ddk2yk1qvkaq0vl2-curl-7.61.0/lib/tls/x86_64/libGL.so.1
      2630:       trying file=/nix/store/9c9vryq51hlw0jr8ddk2yk1qvkaq0vl2-curl-7.61.0/lib/tls/libGL.so.1
      2630:       trying file=/nix/store/9c9vryq51hlw0jr8ddk2yk1qvkaq0vl2-curl-7.61.0/lib/x86_64/x86_64/libGL.so.1
      2630:       trying file=/nix/store/9c9vryq51hlw0jr8ddk2yk1qvkaq0vl2-curl-7.61.0/lib/x86_64/libGL.so.1
      2630:       trying file=/nix/store/9c9vryq51hlw0jr8ddk2yk1qvkaq0vl2-curl-7.61.0/lib/x86_64/libGL.so.1
      2630:       trying file=/nix/store/9c9vryq51hlw0jr8ddk2yk1qvkaq0vl2-curl-7.61.0/lib/libGL.so.1
      2630:       trying file=/nix/store/mb471p2iqq73lfz9z41p7gbszpa3rk9r-sane-config/lib/sane/tls/x86_64/x86_64/libGL.so.1
      2630:       trying file=/nix/store/mb471p2iqq73lfz9z41p7gbszpa3rk9r-sane-config/lib/sane/tls/x86_64/libGL.so.1
      2630:       trying file=/nix/store/mb471p2iqq73lfz9z41p7gbszpa3rk9r-sane-config/lib/sane/tls/x86_64/libGL.so.1
      2630:       trying file=/nix/store/mb471p2iqq73lfz9z41p7gbszpa3rk9r-sane-config/lib/sane/tls/libGL.so.1
      2630:       trying file=/nix/store/mb471p2iqq73lfz9z41p7gbszpa3rk9r-sane-config/lib/sane/x86_64/x86_64/libGL.so.1
      2630:       trying file=/nix/store/mb471p2iqq73lfz9z41p7gbszpa3rk9r-sane-config/lib/sane/x86_64/libGL.so.1
      2630:       trying file=/nix/store/mb471p2iqq73lfz9z41p7gbszpa3rk9r-sane-config/lib/sane/x86_64/libGL.so.1
      2630:       trying file=/nix/store/mb471p2iqq73lfz9z41p7gbszpa3rk9r-sane-config/lib/sane/libGL.so.1
      2630:       trying file=/run/opengl-driver/lib/tls/x86_64/x86_64/libGL.so.1
      2630:       trying file=/run/opengl-driver/lib/tls/x86_64/libGL.so.1
      2630:       trying file=/run/opengl-driver/lib/tls/x86_64/libGL.so.1
      2630:       trying file=/run/opengl-driver/lib/tls/libGL.so.1
      2630:       trying file=/run/opengl-driver/lib/x86_64/x86_64/libGL.so.1
      2630:       trying file=/run/opengl-driver/lib/x86_64/libGL.so.1
      2630:       trying file=/run/opengl-driver/lib/x86_64/libGL.so.1
      2630:       trying file=/run/opengl-driver/lib/libGL.so.1
      2630:       trying file=/run/opengl-driver-32/lib/tls/x86_64/x86_64/libGL.so.1
      2630:       trying file=/run/opengl-driver-32/lib/tls/x86_64/libGL.so.1
      2630:       trying file=/run/opengl-driver-32/lib/tls/x86_64/libGL.so.1
      2630:       trying file=/run/opengl-driver-32/lib/tls/libGL.so.1
      2630:       trying file=/run/opengl-driver-32/lib/x86_64/x86_64/libGL.so.1
      2630:       trying file=/run/opengl-driver-32/lib/x86_64/libGL.so.1
      2630:       trying file=/run/opengl-driver-32/lib/x86_64/libGL.so.1
      2630:       trying file=/run/opengl-driver-32/lib/libGL.so.1
      2630:      search cache=/nix/store/fg4yq8i8wd08xg3fy58l6q73cjy8hjr2-glibc-2.27/etc/ld.so.cache
      2630:      search path=/nix/store/fg4yq8i8wd08xg3fy58l6q73cjy8hjr2-glibc-2.27/lib/tls/x86_64/x86_64:/nix/store/fg4yq8i8wd08xg3fy58l6q73cjy8hjr2-glibc-2.27/lib/tls/x86_64:/nix/store/fg4yq8i8wd08xg3fy58l6q73cjy8hjr2-glibc-2.27/lib/tls/x86_64:/nix/store/fg4yq8i8wd08xg3fy58l6q73cjy8hjr2-glibc-2.27/lib/tls:/nix/store/fg4yq8i8wd08xg3fy58l6q73cjy8hjr2-glibc-2.27/lib/x86_64/x86_64:/nix/store/fg4yq8i8wd08xg3fy58l6q73cjy8hjr2-glibc-2.27/lib/x86_64:/nix/store/fg4yq8i8wd08xg3fy58l6q73cjy8hjr2-glibc-2.27/lib/x86_64:/nix/store/fg4yq8i8wd08xg3fy58l6q73cjy8hjr2-glibc-2.27/lib            (system search path)
      2630:       trying file=/nix/store/fg4yq8i8wd08xg3fy58l6q73cjy8hjr2-glibc-2.27/lib/tls/x86_64/x86_64/libGL.so.1
      2630:       trying file=/nix/store/fg4yq8i8wd08xg3fy58l6q73cjy8hjr2-glibc-2.27/lib/tls/x86_64/libGL.so.1
      2630:       trying file=/nix/store/fg4yq8i8wd08xg3fy58l6q73cjy8hjr2-glibc-2.27/lib/tls/x86_64/libGL.so.1
      2630:       trying file=/nix/store/fg4yq8i8wd08xg3fy58l6q73cjy8hjr2-glibc-2.27/lib/tls/libGL.so.1
      2630:       trying file=/nix/store/fg4yq8i8wd08xg3fy58l6q73cjy8hjr2-glibc-2.27/lib/x86_64/x86_64/libGL.so.1
      2630:       trying file=/nix/store/fg4yq8i8wd08xg3fy58l6q73cjy8hjr2-glibc-2.27/lib/x86_64/libGL.so.1
      2630:       trying file=/nix/store/fg4yq8i8wd08xg3fy58l6q73cjy8hjr2-glibc-2.27/lib/x86_64/libGL.so.1
      2630:       trying file=/nix/store/fg4yq8i8wd08xg3fy58l6q73cjy8hjr2-glibc-2.27/lib/libGL.so.1
      2630:
/nix/store/a1jmb86qk6fj3zvdmixhpwxlv1phliw6-openarena-0.8.8/openarena-0.8.8/openarena.x86_64: error while loading shared libraries: libGL.so.1: cannot open shared object file: No such file or directory
```

Same for minetest package:
```
$ minetest
libGL error: unable to load driver: radeonsi_dri.so
libGL error: driver pointer missing
libGL error: failed to load driver: radeonsi
libGL error: unable to load driver: radeonsi_dri.so
libGL error: driver pointer missing
libGL error: failed to load driver: radeonsi
libGL error: unable to load driver: swrast_dri.so
libGL error: failed to load driver: swrast
X Error of failed request:  BadValue (integer parameter out of range for operation)
  Major opcode of failed request:  156 (GLX)
  Minor opcode of failed request:  24 (X_GLXCreateNewContext)
  Value in failed request:  0x0
  Serial number of failed request:  45
  Current serial number in output stream:  46
```

I would appreciate if someone can explain how to point these to correct library or recompile, checking the store and pushing these off and back from configuration.nix was fruitless.

Strangely, another Opengl application - Zandronum, works. Glxinfo works as well.
