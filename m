From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] peruse: 1.1 -> 1.2
Date: Mon, 02 Jan 2017 15:07:55 +0000
Message-ID: <21510.c269983972@nixpkgs.nixlore.dev>
In-Reply-To: <21510@nixpkgs.nixlore.dev>
References: <21510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21510#issuecomment-269983972
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92, the ```makeQtWrapper``` bit creates a wrapper that sets up the correct environment variables in a separate derivation. If you are executing the raw peruse binary directly, it fails with the message you are seeing.
```
#! /nix/store/hs9zk8bc1w6hc8s8k7hyl5p0sx02l25w-bash-4.3-p46/bin/bash -e
export PATH=$PATH${PATH:+:}/nix/store/jy8yvzf0v7rrnm37hdid64wm3q6ivdmi-peruse-1.2/bin
export XDG_CONFIG_DIRS=/nix/store/jy8yvzf0v7rrnm37hdid64wm3q6ivdmi-peruse-1.2/share${XDG_CONFIG_DIRS:+:}$XDG_CONFIG_DIRS
export XDG_DATA_DIRS=/nix/store/jy8yvzf0v7rrnm37hdid64wm3q6ivdmi-peruse-1.2/etc/xdg${XDG_DATA_DIRS:+:}$XDG_DATA_DIRS
export QML_IMPORT_PATH="/nix/store/jy8yvzf0v7rrnm37hdid64wm3q6ivdmi-peruse-1.2/lib/qt5/imports"
export QML2_IMPORT_PATH="/nix/store/jy8yvzf0v7rrnm37hdid64wm3q6ivdmi-peruse-1.2/lib/qt5/qml"
export QT_PLUGIN_PATH="/nix/store/jy8yvzf0v7rrnm37hdid64wm3q6ivdmi-peruse-1.2/lib/qt5/plugins"
exec -a "$0" /nix/store/3y9398frym576z1p3n6xyx52xnhdbbvk-peruse-1.2/bin/peruse "${extraFlagsArray[@]}" "$@"
```
