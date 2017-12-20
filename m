From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm 5: 5.0.0 -> 5.0.1
Date: Wed, 20 Dec 2017 20:28:44 +0000
Message-ID: <32870.c353173989@nixpkgs.nixlore.dev>
In-Reply-To: <32870@nixpkgs.nixlore.dev>
References: <32870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32870#issuecomment-353173989
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**None of the following is relevant to this PR!**

Turns out huge rebuilds and nox-review and nix-build don't play nice, resulting in a PR I just filed against nox. Weeee.

----

Looks like memory exhaustion was due to boehmgc, message below :(.  Chasing a bit suggests perhaps building with [large config enabled](https://github.com/NixOS/nixpkgs/blob/5421d2908f776fc86cb79d8ee3bfad51596c7776/pkgs/development/libraries/boehm-gc/default.nix#L1) might help?
```
Too many heap sections: Increase MAXHINCR or MAX_HEAP_SECTS
```
Update:

Looks like [boehmgc's "small" (default) config is at 8GB](https://github.com/tholp/bdwgc/blob/83577ec14b73e574ee0ceacf26a91a0205984bfc/include/private/gc_priv.h#L1140) which matches that I'm seeing before nix reports the above error.

Update 2:

Looks like the sort of command nox-review uses (`nix-build -A attr1 -A attr2 ...`) causes Nix to use a lot of memory!
Seeing the memory error (8GB used) when using only ~10% of the attributes it generates to review this PR O:).

Replacing the command with a single expression with all the attributes in an array fixes the memory usage!

Might not be perfect, but for completeness here's what I mean:
```
$ nix-build -E - <<EOF
  let e = import /home/will/.nox/nixpkgs { };
  in [
    e.openscad
    e.kdeFrameworks.kidletime
    e.python36Packages.secretstorage
    e.cherrytree
    e.firefoxWrapper
    e.haxe
    e.virtmanager
    e.ibus-engines.libpinyin
    e.kdeApplications.l10n.zh_TW.qt4
    e.toxic
    e.inkscape
    e.kdeApplications.akonadi-contacts
    e.kdeApplications.l10n.el.qt4
    e.gnome3.gnome-bluetooth
    e.moonlight-embedded
    e.eid-viewer
    e.cataclysm-dda
    e.libvirt
    e.libsForQt5.modemmanager-qt
    e.cataclysm-dda-git
    e.debian_devscripts
    e.hash-slinger
    e.fcitx-engines.unikey
    ...
    e.kdeApplications.konsole
    e.zeal
    e.xfce.xfce4_pulseaudio_plugin
    e.libsForQt5.libdbusmenu
    e.dotnetPackages.OpenNAT
    e.seyren
    e.jing
    e.gnome2.libgnomeprint
    e.asciidoc-full-with-plugins
    e.libsForQt5.kitemviews
    e.jfbview
    e.sound-juicer
    e.envoy
    e.git-crypt
    e.dleyna-renderer
    e.libsForQt56.libopenshot
    e.synthv1
    e.numix-sx-gtk-theme
    e.kdeApplications.libkcddb
]
EOF
```
