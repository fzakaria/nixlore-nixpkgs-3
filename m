From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dwarf-fortress: 0.44.10 -> 0.44.11
Date: Sat, 30 Jun 2018 23:46:38 +0000
Message-ID: <42554.c401573306@nixpkgs.nixlore.dev>
In-Reply-To: <42554@nixpkgs.nixlore.dev>
References: <42554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42554#issuecomment-401573306
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still an issue with stonesense, looks like it might be missing a dependency:

```/tmp/nix-build-dfhack-0.44.11-alpha1.drv-0/source/plugins/stonesense/GUI.cpp:77:1: error: 'GLhandleARB' does not name a type; did you mean 'sighandler_t'?
 GLhandleARB tinter;
 ^~~~~~~~~~~
 sighandler_t
/tmp/nix-build-dfhack-0.44.11-alpha1.drv-0/source/plugins/stonesense/GUI.cpp:78:1: error: 'GLhandleARB' does not name a type; did you mean 'sighandler_t'?
 GLhandleARB tinter_shader;
 ^~~~~~~~~~~
 sighandler_t
make[2]: *** [plugins/stonesense/CMakeFiles/stonesense.dir/build.make:271: plugins/stonesense/CMakeFiles/stonesense.dir/GUI.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:4501: plugins/stonesense/CMakeFiles/stonesense.dir/all] Error 2
make: *** [Makefile:152: all] Error 2
builder for '/nix/store/mi2bwx708rvm3l6m43cj0fz2i6s48amr-dfhack-0.44.11-alpha1.drv' failed with exit code 2
```
