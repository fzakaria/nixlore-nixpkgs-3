From: "pedrolcl" <pedrolcl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: vmpk: 0.5.1 -> 0.6.2
Date: Mon, 09 Apr 2018 20:07:03 +0000
Message-ID: <33491.c379877466@nixpkgs.nixlore.dev>
In-Reply-To: <33491@nixpkgs.nixlore.dev>
References: <33491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33491#issuecomment-379877466
X-GitHub-Login: pedrolcl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As I've said privately by email, this is probably related to this comment on drumstick/default.nix :

#Temporarily remove drumstick-piano; Gives segment fault. Submitted ticket

No, nobody submitted any ticket to the drumstick tracker:
https://sourceforge.net/p/drumstick/bugs/

Both drumstick-vpiano and VMPK use the "drumstick-rt" library. This library is a very thin interface, where the main functionality resides on plugins. This is a layout of the build/lib directory on a normal cmake compilation:

```
drumstick-build$ tree lib/
lib/
├── drumstick
│   ├── libdrumstick-rt-alsa-in.so
│   ├── libdrumstick-rt-alsa-out.so
│   ├── libdrumstick-rt-eassynth.so
│   ├── libdrumstick-rt-net-in.so
│   ├── libdrumstick-rt-net-out.so
│   ├── libdrumstick-rt-oss-in.so
│   └── libdrumstick-rt-oss-out.so
```

The plugins should be installed somewhere libdrumstick-rt will search, for instance: "../lib{,32,64}/drumstick" (relative to the executable location), or QCoreApplication::libraryPaths() + "/drumstick" where Qt5 search its own plugins, or setting the environment variable $DRUMSTICKRT pointing to the plugins directory (for testing and development scenarios). These are Qt style plugins, so the usual restrictions about version, compiler, build options, etc. apply here.

By the way: drumstick-1.1.1 doesn't build the fluidsynth direct output plugin anymore by default (you need to patch the build system if you want it). But does build an "eassynth" one that depends on libpulse-simple, so please take care of this dependency as well. The goal of this movement is that any user installing VMPK or drusmtick-vpiano should be able to get sound at once, without needing to download soundfonts, or configuring anything. Only installing and instantly enjoying.

Regards,
Pedro
