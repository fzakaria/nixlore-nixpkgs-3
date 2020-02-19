From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Theme is broken on several tabs of systemsettings5
Date: Wed, 19 Feb 2020 09:31:14 +0000
Message-ID: <79713.c588122252@nixpkgs.nixlore.dev>
In-Reply-To: <79713@nixpkgs.nixlore.dev>
References: <79713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79713#issuecomment-588122252
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like we have 3 issues:

1. systemsettings crashes due to missing plugins, ie: incorrect QT_PLUGIN_PATH

2. entries in QT_PLUGIN_PATH are duplicated
```
$ echo $QT_PLUGIN_PATH | tr ':' "\n" | wc -l
90

$ echo $QT_PLUGIN_PATH | tr ':' "\n" | sort -u | wc -l
49
```

3. qqc2-desktop is not packaged (and used) to provide default look and feel of qtquick2 components: https://www.archlinux.org/packages/extra/x86_64/qqc2-desktop-style/ But despite showing on the arch package as being a dependency of `plasma-integration`, our plasma-integration package doesn't use it for anything. See the wip pr.
