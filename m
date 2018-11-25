From: "svanderburg" <svanderburg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] autoPatchelfHook: Fixes/improvements for Android SDK emulator
Date: Sun, 25 Nov 2018 23:20:44 +0000
Message-ID: <50802.c441483196@nixpkgs.nixlore.dev>
In-Reply-To: <50802@nixpkgs.nixlore.dev>
References: <50802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50802#issuecomment-441483196
X-GitHub-Login: svanderburg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Great now it seems to work a lot better. I have managed to make the basic test cases work (deploying an SDK installation with some plugins, building an APK, and launching the emulator).

Unfortunately, when try to compile the `hello-jni` example (that depends on the Android NDK), I'm still running into a problem:

```
setting RPATH to: /nix/store/1fd7ybkplw7cjx6hyiiyvb03abx0l0iz-ncurses-6.1-abi5-compat/lib:/nix/store/1fd7ybkplw7cjx6hyiiyvb03abx0l0iz-ncurses-6.1-abi5-compat/lib
searching for dependencies of prebuilt/linux-x86_64/bin/yasm
searching for dependencies of prebuilt/linux-x86_64/bin/python2
searching for dependencies of prebuilt/linux-x86_64/lib/python2.7/config/python.o
wrong ELF type
builder for '/nix/store/9zvwb63r9pcv4az6q1fsvlj8s5hymv26-ndk-bundle-18.1.5063045.drv' failed with exit code 1
```

Apparently, it recurses into a directory that provides an object file (python.o). `autoPatchelf` tries to patch it. With my `autopatchelf` implementation this file is skipped because I use the `file` command to determine whether a file is an appropriate ELF binary or not. Yours apparently works different. Would it be possible to exclude ordinary `.o` files so that the patch process succeeds?

(As a sidenote: it's really stupid of the Android package maintainers to include this file, but this something we have to live with)
