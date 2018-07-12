From: "tadfisher" <tadfisher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Zoom GUI is not shown
Date: Thu, 12 Jul 2018 19:14:46 +0000
Message-ID: <43350.c404620562@nixpkgs.nixlore.dev>
In-Reply-To: <43350@nixpkgs.nixlore.dev>
References: <43350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43350#issuecomment-404620562
X-GitHub-Login: tadfisher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out the issue was missing QML2 imports. This was discovered by comparing:

```
NIXPKGS_ALLOW_UNFREE=1 QT_DEBUG_PLUGINS=1 nix run -f  https://github.com/nixos/nixpkgs/archive/master.tar.gz \
-u PATH -c zoom-us
```

to

```
NIXPKGS_ALLOW_UNFREE=1 QT_DEBUG_PLUGINS=1 nix run -f  https://github.com/nixos/nixpkgs/archive/master.tar.gz \
-c zoom-us
```

and looking for libraries loaded by the latter but not the former.

One fix was to add a `QML2_IMPORT_PATHS` environment variable to the wrapper, but I found it simpler to re-use `libsForQt5.env` to build an environment with all the Qt dependencies symlinked in place and using its `qt.conf`. The package should be easier to maintain as a result since you don't have to know what feature each qt5 package is meant to provide.
