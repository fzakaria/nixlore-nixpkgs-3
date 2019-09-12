From: "mat8913" <mat8913@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lyx: use qt5's mkDerivation
Date: Thu, 12 Sep 2019 16:15:39 +0000
Message-ID: <68592.c530898632@nixpkgs.nixlore.dev>
In-Reply-To: <68592@nixpkgs.nixlore.dev>
References: <68592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68592#issuecomment-530898632
X-GitHub-Login: mat8913
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I'll do as you suggested, but I think the current `wrapProgram` stuff works fine too, it just does two layers of wrapping:

```
$ cat /nix/store/d6xlpk9a3k8pq0i278ixi1hnbdbcrzay-lyx-2.3.0/bin/lyx
#! /nix/store/l6h4ya0wzb4b8mr0y58k2gh2nhfql4sn-bash-4.4-p23/bin/bash -e
export PATH='/nix/store/0hk0wj90hbhp27gsqrn38v0jp0n66ri4-python-2.7.16/bin'${PATH:+':'}$PATH
exec -a "$0" "/nix/store/d6xlpk9a3k8pq0i278ixi1hnbdbcrzay-lyx-2.3.0/bin/.lyx-wrapped_"  "${extraFlagsArray[@]}" "$@"

$ cat /nix/store/d6xlpk9a3k8pq0i278ixi1hnbdbcrzay-lyx-2.3.0/bin/.lyx-wrapped_
#! /nix/store/l6h4ya0wzb4b8mr0y58k2gh2nhfql4sn-bash-4.4-p23/bin/bash -e
export QT_PLUGIN_PATH='/nix/store/39wkf49c5irnl9zqlbf0if94kifs0n72-qtbase-5.12.3-bin/lib/qt-5.12.3/plugins'${QT_PLUGIN_PATH:+':'}$QT_PLUGIN_PATH
export QT_PLUGIN_PATH='/nix/store/iw2acy605vdshjcll65vg1gw9bp8bvln-qtsvg-5.12.3-bin/lib/qt-5.12.3/plugins'${QT_PLUGIN_PATH:+':'}$QT_PLUGIN_PATH
export QT_PLUGIN_PATH='/nix/store/vg8d0slp2923jn6h3a09vmpjhl780aib-qtdeclarative-5.12.3-bin/lib/qt-5.12.3/plugins'${QT_PLUGIN_PATH:+':'}$QT_PLUGIN_PATH
export QML2_IMPORT_PATH='/nix/store/vg8d0slp2923jn6h3a09vmpjhl780aib-qtdeclarative-5.12.3-bin/lib/qt-5.12.3/qml'${QML2_IMPORT_PATH:+':'}$QML2_IMPORT_PATH
export QML2_IMPORT_PATH='/nix/store/fd9cmafwl9xd0208c175md7f47wgpbhs-qtquickcontrols-5.12.3/lib/qt-5.12.3/qml'${QML2_IMPORT_PATH:+':'}$QML2_IMPORT_PATH
export QT_PLUGIN_PATH='/nix/store/xy8xg28s9kqwkr5vjcbl2hms618qj15y-qtwayland-5.12.3-bin/lib/qt-5.12.3/plugins'${QT_PLUGIN_PATH:+':'}$QT_PLUGIN_PATH
export QML2_IMPORT_PATH='/nix/store/xy8xg28s9kqwkr5vjcbl2hms618qj15y-qtwayland-5.12.3-bin/lib/qt-5.12.3/qml'${QML2_IMPORT_PATH:+':'}$QML2_IMPORT_PATH
export XDG_DATA_DIRS='/nix/store/d6xlpk9a3k8pq0i278ixi1hnbdbcrzay-lyx-2.3.0/share'${XDG_DATA_DIRS:+':'}$XDG_DATA_DIRS
exec -a "$0" "/nix/store/d6xlpk9a3k8pq0i278ixi1hnbdbcrzay-lyx-2.3.0/bin/.lyx-wrapped"  "${extraFlagsArray[@]}" "$@"
```
