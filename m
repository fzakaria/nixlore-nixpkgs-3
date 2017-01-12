From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tdesktop: 0.10.19 -> 1.0.0
Date: Thu, 12 Jan 2017 08:31:54 +0000
Message-ID: <21821.c272104053@nixpkgs.nixlore.dev>
In-Reply-To: <21821@nixpkgs.nixlore.dev>
References: <21821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21821#issuecomment-272104053
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does it build for you? I have this when trying:

```
building path(s) ‘/nix/store/32p78l86cz96zfbxnbwcchp6k81kmgp5-telegram-desktop-1.0.0’
unpacking source archive /nix/store/r3f3f9mp7acm2lcn0imc9diqzzypawiw-tdesktop-v1.0.0-src
source root is tdesktop-v1.0.0-src
applying patch /nix/store/16p3pj8xyl8y4ndjdi9ayazf95aaasw1-telegram-desktop-99bb051/aur-fixes.diff
patching file Telegram/SourceFiles/platform/linux/linux_libs.cpp
patching file Telegram/SourceFiles/platform/linux/linux_libs.h
patching file Telegram/SourceFiles/stdafx.cpp
patching file Telegram/gyp/Telegram.gyp
Hunk #1 succeeded at 79 (offset 1 line).
patching file Telegram/gyp/qt.gypi
patching file Telegram/gyp/telegram_linux.gypi
Hunk #2 FAILED at 42.
1 out of 2 hunks FAILED -- saving rejects to file Telegram/gyp/telegram_linux.gypi.rej

builder for ‘/nix/store/wcddn44614j8lx237b8lp0xfw93psgjy-telegram-desktop-1.0.0.drv’ failed with exit code 1
error: build of ‘/nix/store/wcddn44614j8lx237b8lp0xfw93psgjy-telegram-desktop-1.0.0.drv’ failed
```

Supposedly you need to also update patch from AUR. FWIW I'm testing atop current unstable channel (I don't think it can influence a bad patch however).
