From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: FOSS music trackers packaging effort
Date: Tue, 22 Jun 2021 14:50:29 +0000
Message-ID: <81815.c866051561@nixpkgs.nixlore.dev>
In-Reply-To: <81815@nixpkgs.nixlore.dev>
References: <81815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81815#issuecomment-866051561
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I picked afew projects from the list that I've heard of before / seemed interesting and hacked-together overlays:

#### Chibitracker

Requires some patching to build for x86_64-linux, builds fine out-of-the-box for i686-linux (via `pkgsi686Linux.chibitracker`).

[package-chibitracker.txt](https://github.com/NixOS/nixpkgs/files/6695223/package-chibitracker.txt)

![grafik](https://user-images.githubusercontent.com/23431373/122936667-a05ac300-d371-11eb-8a53-78cb585b8a82.png)

i686 versions works mostly fine, only crashes when exiting. x86_64 can't load a module most of the time and crashes with a bus error. It's an interesting little project but it seems abandoned and abit broken, not sure if it makes sense to include this one.

#### AdlibTracker2

x86_64 support requires replacing x86-exclusive inline assembly with equivalent x86_64 assembly… :confused: 

[package-adlibtracker2.txt](https://github.com/NixOS/nixpkgs/files/6695228/package-adlibtracker2.txt)

Compiles on x86_64-linux but crashes immediately. This may be "normal" however because I heard that the AUR's package (which installs the prebuilt Linux version) also crashes for some people in a similar fashion. Not sure what's up with that.

```
  Sample buffer size: 1024 samples (requested 2048)
  Sampling rate: 49716 Hz (requested 49716)
Reading configuration file ... not found!
An unhandled exception occurred at $00000000004B200E:
EAccessViolation: Access violation
  $00000000004B200E
```

i686-linux doesn't build because i686 fpc fails to build for me. The project might still be active.

#### Arkostracker2

The project is still binary-only for now but I tried to package it regardless.

[package-arkostracker2.txt](https://github.com/NixOS/nixpkgs/files/6695244/package-arkostracker2.txt)

It "builds" but fails on me when it tries to draw via libGL. Maybe this works on an actual NixOS machine.

```
bt1cn@pcclu01:/dev/shm$ nixGL ./result/bin/ArkosTracker2 
./result/bin/ArkosTracker2() [0x7c8ce7]
./result/bin/ArkosTracker2() [0x70c009]
./result/bin/ArkosTracker2() [0x7bab0d]
/nix/store/sbbifs2ykc05inws26203h0xwcadnf0l-glibc-2.32-46/lib/libpthread.so.0(+0x13700) [0x7f17fd936700]
/nix/store/hpnazqkp4zbm2pkp1xj4whmld2zhwv0r-libglvnd-1.3.3/lib/libGLX.so.0(+0xa415) [0x7f17fd30b415]
/nix/store/hpnazqkp4zbm2pkp1xj4whmld2zhwv0r-libglvnd-1.3.3/lib/libGLX.so.0(glXChooseVisual+0x13) [0x7f17fd304633]
./result/bin/ArkosTracker2() [0xa67d16]
./result/bin/ArkosTracker2() [0x9620d7]
./result/bin/ArkosTracker2() [0x9a5147]
./result/bin/ArkosTracker2() [0x6c4f53]
./result/bin/ArkosTracker2() [0x70cf1b]
./result/bin/ArkosTracker2() [0x85984a]
./result/bin/ArkosTracker2() [0x4e8b1b]
/nix/store/sbbifs2ykc05inws26203h0xwcadnf0l-glibc-2.32-46/lib/libc.so.6(__libc_start_main+0xed) [0x7f17fd3c9ded]
./result/bin/ArkosTracker2() [0x4eace9]
/home/bt1cn/.nix-profile/bin/nixGL: line 6:  8477 Killed                  "$@"
```

Last release was on March 21, 2021 so it's very much in development still.

#### psycle

The `qpsycle` project isn't available on their SVN repository anymore. There is a new `cpsycle` rewrite that's in active development but it only has a build script for Windows. `psycle-core` etc are still available and buildable on Linux, albeit with some fixes.

[package-psycle.txt](https://github.com/NixOS/nixpkgs/files/6695245/package-psycle.txt)

This is only a command-line-only player however, and so far I've been unable to get any sound out of it. Psycle modules embed the names of the plugins they need… with a DLL extension. I don't know if that affects the plugin loading. I saw in strace that it also tries to find a config.xml at some point. ALSA also doesn't seem to work & causes an abortion.

#### 1tracker

I gave this a quick attempt. I think it's trying to test something by writing to the nix store at runtime - which obviously fails - so it instantly errors. I'll try to look into this more. I think it's still active.

[package-1tracker.txt](https://github.com/NixOS/nixpkgs/files/6695251/package-1tracker.txt)

(Excuse the monitor photo, any button press will close the window)
![IMG_20210622_134625](https://user-images.githubusercontent.com/23431373/122946458-a8b6fc00-d379-11eb-931b-cdc32a398e6d.jpg)

---

[ZorroTracker](https://github.com/ZorroTrackerDev/ZorroTracker) is a very new, WIP and active project (since there's some minor financial backing behind it) but it's Electron-based. I have no clue how to build that from source and gave up on it.
