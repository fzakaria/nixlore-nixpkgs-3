From: "jorsn" <jorsn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: virtscreen broken by qt wrapper changes
Date: Sun, 04 Oct 2020 11:24:12 +0000
Message-ID: <84511.c703241000@nixpkgs.nixlore.dev>
In-Reply-To: <84511@nixpkgs.nixlore.dev>
References: <84511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84511#issuecomment-703241000
X-GitHub-Login: jorsn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I didn't test virtscreen but I have some tips:

1. Have a look at `pkgs/development/libraries/qt-5/mkDerivation.nix`. That's most of the definition of `mkDerivationWith`. You can see, e.g., that `wrapQtAppsHook` is already in `nativeBuildInputs`.
2. `dontWrapQtApps = true` is appropriate here, because Python executables get already wrapped if using `buildPythonApplication`.
3. But using `wrapQtApp` manually then is probably mainly for controlling exactly when something is wrapped. Python apps are already wrapped, and you probably don't want to wrap the wrapper. You rather amend them by adding `"\${qtWrapperArgs[@]}"` to `makeWrapperArgs`. Have a look at the reference for `buildPythonPackage` in the [python section](https://nixos.org/manual/nixpkgs/stable/#reference) of the manual and at the [discussion](https://nixos.org/manual/nixpkgs/stable/#ssec-gnome-common-issues) of simultaneous gnome, qt and python wrappers. An example is [in a PR of mine](https://github.com/NixOS/nixpkgs/pull/91291/files).
3. The global nipkgs scope uses qt-5.15 by default while python3Packages use qt-5.14.  Therefore you either need to use `libsForQt14.callPackage`, or you use `python3Packages.callPackage` and use `qt5`/`libsForQt5` as a package input.  The second method ensures that you always get the same `qt5` the current `python*Packages` are using.

If you then still have problems, feel free to ask again.
