From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] draftsight: 2018SP2 -> 2019SP0
Date: Sat, 05 Oct 2019 11:19:08 +0000
Message-ID: <65065.c538641019@nixpkgs.nixlore.dev>
In-Reply-To: <65065@nixpkgs.nixlore.dev>
References: <65065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65065#issuecomment-538641019
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`qtWrapperArgs` needs to be one string.

```diff
- "--prefix" "QT_XKB_CONFIG_ROOT" ":" "${xkeyboard_config}/share/X11/xkb"
+ "--prefix QT_XKB_CONFIG_ROOT : ${xkeyboard_config}/share/X11/xkb"
```

and I think you should be using `libsForQt5.callPackage`

```diff
- draftsight = qt5.callPackage ../applications/graphics/draftsight { };
+ draftsight = libsForQt5.callPackage ../applications/graphics/draftsight { };
```

Can you also check if the executable at `$out/bin` is a script and not a wrapper?

Also, there was a regression on 19.09 and master recently that prevent `wrapGAppsHook` from following symlinks and wrapping the binaries. https://github.com/NixOS/nixpkgs/commit/15e99a06a8d06f992ff4b148ee2cbeaf763a674f
Do you have ^ commit in your branch? (i.e rebase?)
