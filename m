From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Fix GTK dependencies in wrappers
Date: Tue, 21 Mar 2017 12:50:15 +0000
Message-ID: <24133.c288068333@nixpkgs.nixlore.dev>
In-Reply-To: <24133@nixpkgs.nixlore.dev>
References: <24133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24133#issuecomment-288068333
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ttuegel 
```
#! /nix/store/2nflzcrfs8xlnghx4v6gb9wk31rwh9r6-bash-4.4-p5/bin/bash -e
export PATH=$PATH${PATH:+:}/nix/store/8inkcdibcx98s5fa3qkpby4h6q1kn7kl-okular-16.12.3/bin
export XDG_CONFIG_DIRS=/nix/store/8inkcdibcx98s5fa3qkpby4h6q1kn7kl-okular-16.12.3/etc/xdg${XDG_CONFIG_DIRS:+:}$XDG_CONFIG_DIRS
export XDG_DATA_DIRS=/nix/store/8inkcdibcx98s5fa3qkpby4h6q1kn7kl-okular-16.12.3/share:/nix/store/qhc2mc8kgrjg1lgjqryz0bgkw1jcd1lj-gtk+3-3.22.8/share/gsettings-schemas/gtk+3-3.22.8${XDG_DATA_DIRS:+:}$XDG_DATA_DIRS
export QML_IMPORT_PATH="/nix/store/8inkcdibcx98s5fa3qkpby4h6q1kn7kl-okular-16.12.3/lib/qt5/imports"
export QML2_IMPORT_PATH="/nix/store/8inkcdibcx98s5fa3qkpby4h6q1kn7kl-okular-16.12.3/lib/qt5/qml"
export QT_PLUGIN_PATH="/nix/store/8inkcdibcx98s5fa3qkpby4h6q1kn7kl-okular-16.12.3/lib/qt5/plugins"
export GIO_EXTRA_MODULES=/nix/store/g37zbc9sd140amn82aifn1b27m9n9hmp-dconf-0.26.0-lib/lib/gio/modules${GIO_EXTRA_MODULES:+:}$GIO_EXTRA_MODULES
exec -a ""$0"" "/nix/store/7b9r0nq7rg2anp7g89wz8dnpkgfh7nya-okular-16.12.3/bin/okular"  "${extraFlagsArray[@]}" "$@"
```

Notice that `okular` is not wrapped by `makeQtWrapper`, rather by `kdeWrapper` which has different code (I wanted to unify them but let's skip this for minimal patch).
