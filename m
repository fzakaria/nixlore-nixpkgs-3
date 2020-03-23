From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] linphone: 3.12.0 -> unstable-2020-03-06
Date: Mon, 23 Mar 2020 16:58:30 +0000
Message-ID: <82939.c602728058@nixpkgs.nixlore.dev>
In-Reply-To: <82939@nixpkgs.nixlore.dev>
References: <82939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82939#issuecomment-602728058
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nope, not able to figure this out yet.. `nix-build -A linphone` fails at installation phase:

```
Install the project...
-- Install configuration: "RelWithDebInfo"
-- Installing: /build/linphone-desktop-971997e/build/OUTPUT/share/applications/linphone.desktop
-- Installing: /build/linphone-desktop-971997e/build/OUTPUT/share/icons/hicolor/scalable/apps/linphone.svg
-- Installing: /build/linphone-desktop-971997e/build/OUTPUT/share/icons/hicolor/16x16/apps/linphone.png
-- Installing: /build/linphone-desktop-971997e/build/OUTPUT/share/icons/hicolor/22x22/apps/linphone.png
-- Installing: /build/linphone-desktop-971997e/build/OUTPUT/share/icons/hicolor/24x24/apps/linphone.png
-- Installing: /build/linphone-desktop-971997e/build/OUTPUT/share/icons/hicolor/32x32/apps/linphone.png
-- Installing: /build/linphone-desktop-971997e/build/OUTPUT/share/icons/hicolor/64x64/apps/linphone.png
-- Installing: /build/linphone-desktop-971997e/build/OUTPUT/share/icons/hicolor/128x128/apps/linphone.png
-- Installing: /build/linphone-desktop-971997e/build/OUTPUT/share/icons/hicolor/256x256/apps/linphone.png
CMake Error at cmake_builder/linphone_package/cmake_install.cmake:49 (file):
  file INSTALL cannot find
  "/build/linphone-desktop-971997e/build/linphone-sdk/desktop//nix/store/29kw664qqa6v6bpvlhv99ks1yi56s43j-linphone-desktop-unstable-2020-03-06/bin":
  No such file or directory.
Call Stack (most recent call first):
  cmake_install.cmake:80 (include)


make: *** [Makefile:140: install] Error 1
```

That directory it cannot find is just messed up.. It's a combination of two absolute paths. I haven't been able to figure out yet what flags should I pass to make it work. I tried patching some cmake files too but couldn't make it work. I'm not sure if this phase should install the files under `$out/` or is that `/build/.../OUTPUT/` ok. Not familiar with cmake at all..

EDIT: I'll continue tomorrow...
