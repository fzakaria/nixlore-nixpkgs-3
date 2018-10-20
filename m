From: "viric" <viric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Broken cmake file with Qt5.10 full
Date: Sat, 20 Oct 2018 23:10:42 +0000
Message-ID: <40706.c431625058@nixpkgs.nixlore.dev>
In-Reply-To: <40706@nixpkgs.nixlore.dev>
References: <40706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40706#issuecomment-431625058
X-GitHub-Login: viric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe @ttuegel knows how to fix this quickly. I hit the same problem.

It is related to qtbase.patch touching features/data/cmake/Qt5BasicConfig.cmake.in :
https://github.com/NixOS/nixpkgs/blob/release-18.03/pkgs/development/libraries/qt-5/5.10/qtbase.patch#L252-L262

That macro is called by Qt:Gui plugins (which may be from different nix store paths) but the import location is set always to:
```
        set(imported_location "/nix/store/hgkyq8h7hs5whn3kih7ilbhn1vz1k366-qtbase-5.10.1-bin/lib/qt-5.10/plugins/${PLUGIN_LOCATION}")
```

The original post tells about an imageformats plugin, but it happens with others too, like 
/nix/store/k2pnhw6b40ly9lvcpzlghcyc8cvbn90i-qt-full-5.10.1/lib/cmake/Qt5Gui/Qt5Gui_QVirtualKeyboardPlugin.cmake
