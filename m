From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Matplotlib with enableQt = false will attempt to use Qt and if Qt is imported by another package
Date: Mon, 13 Apr 2020 21:18:11 +0000
Message-ID: <85046.c613102853@nixpkgs.nixlore.dev>
In-Reply-To: <85046@nixpkgs.nixlore.dev>
References: <85046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85046#issuecomment-613102853
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sounds like a matplot issue to me as well. You see, according to matplotlib's `default.nix`, pretty much the only difference between building it with qt or without it, is the existence of `pyqt5` in it's `propagatedBuildInputs`:

https://github.com/NixOS/nixpkgs/blob/d1295c460fd1c3ccac6221bd3170574137d606ab/pkgs/development/python-modules/matplotlib/default.nix#L43-L49

I also tested the resulting outputs of matplotlib with and without qt using [dirdiff](https://github.com/will133/vim-dirdiff) and the only main difference is `$out/nix-support/propagated-build-inputs`.

When `nix-shell` creates the environment, it puts in `PYTHONPATH` all `propagatedBuildInputs` of all packages you add to the environment that `python` eventually sees. At this point, I wonder how it detects qt5 in it's environment as [`pyside2`](https://github.com/NixOS/nixpkgs/blob/d1295c460fd1c3ccac6221bd3170574137d606ab/pkgs/development/python-modules/pyside2/default.nix#L26-L30) doesn't require `pyqt5` but only `qt5`.

This also conflicts with their docs: https://matplotlib.org/3.2.1/users/installing.html#install-requirements . Please report this upstream @shuhaowu .

As for this error:

```
qt.qpa.plugin: Could not find the Qt platform plugin "xcb" in ""
This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem
```

This is a known issue with pretty much every python library that requires certain environment to perform GUI stuff. See https://github.com/NixOS/nixpkgs/issues/25351 . See a possible fix in https://github.com/NixOS/nixpkgs/pull/83321 and discussions / broader ideas:

- https://discourse.nixos.org/t/declarative-wrappers/1775
- https://discourse.nixos.org/t/declarative-wrappers-another-idea/6661
- https://github.com/NixOS/nixpkgs/pull/85103
