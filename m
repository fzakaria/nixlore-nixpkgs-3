From: "kirikaza" <kirikaza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] moolticute: 0.30.8 -> 0.42.1
Date: Sun, 29 Sep 2019 08:05:43 +0000
Message-ID: <69670.c536266253@nixpkgs.nixlore.dev>
In-Reply-To: <69670@nixpkgs.nixlore.dev>
References: <69670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69670#issuecomment-536266253
X-GitHub-Login: kirikaza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> $ ./results/moolticute/bin/moolticute --help
> qt.qpa.plugin: Could not find the Qt platform plugin "xcb" in ""
> ```

@jonringer , have you tried to run with envar `QT_DEBUG_PLUGINS=1`? Maybe just `2>&1 | grep xcb` would be enough. I guess the moolticute binary is built against a version of Qt which differs from the version installed. Master branch contains qt-5.12.3 whereas stable channel contains qt-5.12(.0), that's why path to Qt plugins is like `.../qt-5.12.3/...` in master but `.../qt-5.12/...` in stable.
