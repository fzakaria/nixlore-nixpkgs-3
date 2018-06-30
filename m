From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: antimony fails to build
Date: Sat, 30 Jun 2018 10:09:48 +0000
Message-ID: <42811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42811
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

```
[ 98%] Building CXX object app/CMakeFiles/antimony.dir/antimony_autogen/mocs_compilation.cpp.o
In file included from /nix/store/rsa1rsd6c6szy0dmi61599b33aqiy269-python3-3.6.5/include/python3.6m/pytime.h:6:0,
                 from /nix/store/rsa1rsd6c6szy0dmi61599b33aqiy269-python3-3.6.5/include/python3.6m/Python.h:68,
                 from /tmp/nix-build-antimony-0.9.3.drv-0/source/build/app/antimony_autogen/424LE5FWXF/../../../../app/viewport/render/instance.h:3,
                 from /tmp/nix-build-antimony-0.9.3.drv-0/source/build/app/antimony_autogen/424LE5FWXF/moc_instance.cpp:9,
                 from /tmp/nix-build-antimony-0.9.3.drv-0/source/build/app/antimony_autogen/mocs_compilation.cpp:3:
/nix/store/rsa1rsd6c6szy0dmi61599b33aqiy269-python3-3.6.5/include/python3.6m/object.h:448:23: error: expected unqualified-id before ';' token
     PyType_Slot *slots; /* terminated by slot==0. */
                       ^
make[2]: *** [app/CMakeFiles/antimony.dir/build.make:981: app/CMakeFiles/antimony.dir/antimony_autogen/mocs_compilation.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:277: app/CMakeFiles/antimony.dir/all] Error 2
make: *** [Makefile:130: all] Error 2
builder for '/nix/store/6rdi6nwzv5c27hc2grbncny6w6j9khni-antimony-0.9.3.drv' failed with exit code 2
error: build of '/nix/store/6rdi6nwzv5c27hc2grbncny6w6j9khni-antimony-0.9.3.drv' failed
```


### Steps to reproduce

`nix-env -iA nixos.antimony`

## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.16.14, NixOS, 18.09pre142796.4b649a99d84 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.4`
 - channels(root): `"nixos-18.09pre142796.4b649a99d84"`
 - channels(turion): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/42811
