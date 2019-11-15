From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: keepassxc: aborting with `libgcc_s.so.1 must be installed for pthread_cancel to work`
Date: Fri, 15 Nov 2019 15:11:25 +0000
Message-ID: <72818.c554396500@nixpkgs.nixlore.dev>
In-Reply-To: <72818@nixpkgs.nixlore.dev>
References: <72818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72818#issuecomment-554396500
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running it with empty `QT_PLUGIN_PATH` works without errors:
`QT_PLUGIN_PATH= /nix/store/l1l85wlapggm9jiqyxxbj2gggmljn75m-keepassxc-2.5.0/bin/keepassxc`

Bisecting `QT_PLUGIN_PATH` shows that `breeze-qt5` is the cause of the problem. Here is the minimum command line that reproduces the problem:
`QT_PLUGIN_PATH=/nix/store/h3m94pq4chzbpklxq3r6a2n90xkg10ps-breeze-qt5-5.16.5-bin/lib/qt-5.12.3/plugins /nix/store/l1l85wlapggm9jiqyxxbj2gggmljn75m-keepassxc-2.5.0/bin/keepassxc`
