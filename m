From: "user318" <user318@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: awesome fails to build
Date: Fri, 01 Aug 2014 07:26:56 +0000
Message-ID: <3423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3423
X-GitHub-Login: user318
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am using nix-channel https://nixos.org/channels/nixos-unstable. Running "nixos-rebuild switch" fails on awesome. Here is tail of output:

```
[q[pbuilding CMakeFiles/lgi-check.dir/all
[pbuilding CMakeFiles/lgi-check.dir/depend
Scanning dependencies of target lgi-check
[q[pbuilding CMakeFiles/lgi-check
/nix/store/w1471x05k4qnj8hk3k6qh92q2pkfmcn2-lua-5.1.5/bin/.lua-wrapped: (command line):1: module 'lgi' not found:
    no field package.preload['lgi']
    no file '/homeless-shelter/.nix-profile/lib/lua/5.1/lgi.lua'
    no file '/homeless-shelter/.nix-profile/share/lua/5.1/lgi.lua'
    no file '/homeless-shelter/.nix-profile/lib/lua/5.1/lgi.so'
    no file '/homeless-shelter/.nix-profile/share/lua/5.1/lgi.so'
stack traceback:
    [C]: in function 'require'
    (command line):1: in main chunk
    [C]: ?


       WARNING
       =======

 The lgi check failed.
 The Lua GObject introspection package is just a runtime dependency, so it is not
 necessary for building awesome. However, awesome needs it to run.
 Add AWESOME_IGNORE_LGI=1 to your environment to continue.


make[2]: *** [CMakeFiles/lgi-check] Error 1
[qmake[1]: *** [CMakeFiles/lgi-check.dir/all] Error 2
[qmake: *** [all] Error 2
[q[q[qbuilder for `/nix/store/cszchwm5jyylfn88b2lmhb2glpd2saf4-awesome-3.5.5.drv' failed with exit code 2
fetching path `/nix/store/v1jssxhwb84kar1f3pksxik5p8y5hkg5-ubuntu-font-family-0.80'...
fetching path `/nix/store/zr3a2sccf6q64r99j2i3dfmiyjjfrafz-terminus-font-4.38'...
cannot build derivation `/nix/store/8g5nrvf34km89in05lr3pqk2ab7fprcf-system-path.drv': 1 dependencies couldn't be built
killing process 13063
killing process 13062
cannot build derivation `/nix/store/q41h3zlcydfdz7n73wvnr97g9kdh777s-nixos-14.10pre46084.0a750e0.drv': 1 dependencies couldn't be built
error: build of `/nix/store/q41h3zlcydfdz7n73wvnr97g9kdh777s-nixos-14.10pre46084.0a750e0.drv' failed
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/3423
