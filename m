From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Loads qt plugin paths as registered...
Date: Fri, 27 Jul 2018 23:53:04 +0000
Message-ID: <44047.c408565476@nixpkgs.nixlore.dev>
In-Reply-To: <44047@nixpkgs.nixlore.dev>
References: <44047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44047#issuecomment-408565476
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Progress!

Looks like that with the patch applied, using `build-vm` with `services.xserver.desktopManager.plasma5.enable = true;`, there is still an issue when using minor-release mismatched Qt.

Though, this may be solvable. Playing around with the env, I was able to reduce it to two environment variables (both need to be unset).

```
$ /nix/store/.../bin/$app
...
Cannot mix incompatible Qt library (version 0x50b01) with this library (version 0x50b00)
Aborted
$ ( unset KDE_FULL_SESSION XDG_CURRENT_DESKTOP; /nix/store/.../bin/$app )
# [ runs! ]
$ # re-running it here would fail due to using a subshell previously.
```

This means that for Qt things, tests inside and outside Plasma will need to be done. (Good to know!)

* * *

For the record, I have built a 5.11.0 equivalent without the patch to compare

Running without touching the environment results in:

```
qt.qpa.plugin: Could not load the Qt platform plugin "xcb" in "" even though it was found.
```

As it tried using the `libqxcb.so` from qtbase-5.11.1 from the environment.

As expected, unsetting both previous values doesn't change a thing.

* * *

This means that at the current stage: there is improvement, and no regression as far as I tested.

* * *

##### Exploring the variables

 * https://github.com/qt/qtbase/blob/cd542b0094d485e5127794f32e77ea81d9092b05/src/platformsupport/services/genericunix/qgenericunixservices.cpp#L80-L89

They both are *only* used in `detectDesktopEnvironment`, which is in turn used in `QGenericUnixServices::desktopEnvironment()`

This *probably* means that it is rooted into one of the 11 files using this function. A chunk of those are platform definitions, which can be discarded. Left are three files, one using it for indicator support under unity (not an issue here), another using it for font configuration under unity and gnome (not an issue here).

Looks like [`qgenericunixthemes.cpp`](https://github.com/qt/qtbase/blob/5.11/src/platformsupport/themes/genericunix/qgenericunixthemes.cpp) is our culprit. 

It is [Qt's integration for KDE theming that causes issues](https://github.com/qt/qtbase/blob/cd542b0094d485e5127794f32e77ea81d9092b05/src/platformsupport/themes/genericunix/qgenericunixthemes.cpp#L859). unsetting `KDE_FULL_SESSION`, setting `XDG_CURRENT_DESKTOP` to KDE causes the same issue. Doing it again, but with `XDG_CURRENT_DESKTOP=FOO` doesn't cause issues, and using one of the values from the gtk-based environments doesn't seem to cause issue either. (Though this may be because of entirely missing plugin platforms.)

Further investigation is needed, but [this looks like](https://github.com/qt/qtbase/blob/cd542b0094d485e5127794f32e77ea81d9092b05/src/gui/kernel/qguiapplication.cpp#L1211-L1245) it could be solvable if [`qtPluginPrefix`](https://github.com/NixOS/nixpkgs/blob/53bf234c85b7e386d939ac5913366e9e97c8c47d/pkgs/development/libraries/qt-5/modules/qtbase.nix#L152) contained the minor version number too (as suggested on IRC).
