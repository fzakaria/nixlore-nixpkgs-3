From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fcitx-configtool: patch paths to fcitx-remote
Date: Tue, 12 Nov 2019 12:11:21 +0000
Message-ID: <73272.c552867527@nixpkgs.nixlore.dev>
In-Reply-To: <73272@nixpkgs.nixlore.dev>
References: <73272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73272#issuecomment-552867527
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cdepillabout 

Part of `config.h.in`,
```c
#define VERSION_STRING_FULL "@VERSION_STRING_FULL@"
#define DATADIR "@datadir@"
#define LOCALEDIR "@localedir@"
#define EXEC_PREFIX "@exec_prefix@"
#define PACKAGE "@FCITX4_PACKAGE_NAME@"
#define LIBLOCALEDIR "@liblocaledir@"
#define ISO_CODES_PREFIX "@ISO_CODES_PREFIX@"
#define GETTEXT_PACKAGE "fcitx-configtool"
#define FCITX4_MAJOR_VERSION @FCITX4_MAJOR_VERSION@
#define FCITX4_MINOR_VERSION @FCITX4_MINOR_VERSION@
#define FCITX4_PATCH_VERSION @FCITX4_PATCH_VERSION@
// ...
```

And `CMakeLists.txt` fills the placeholders, make them relative paths to `$out`.
```cmake
set(datadir ${CMAKE_INSTALL_PREFIX}/share)
set(localedir ${CMAKE_INSTALL_PREFIX}/share/locale)
set(exec_prefix "${CMAKE_INSTALL_PREFIX}")
set(liblocaledir ${CMAKE_INSTALL_PREFIX}/lib/locale)

configure_file(config.h.in config.h)
```

But it will run `EXEC_PREFIX "/bin/fcitx-remote"` in run-time, which belongs to `fcitx`, to let it reload the config.

Is it better to patch the line `set(exec_prefix "${CMAKE_INSTALL_PREFIX}")` of `CMakeLists.txt`?
