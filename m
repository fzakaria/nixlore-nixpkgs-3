From: "endgame" <endgame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] skypeforlinux: 8.34.0.78 -> 8.42.76.54
Date: Wed, 03 Apr 2019 02:44:49 +0000
Message-ID: <58881.c479309230@nixpkgs.nixlore.dev>
In-Reply-To: <58881@nixpkgs.nixlore.dev>
References: <58881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58881#issuecomment-479309230
X-GitHub-Login: endgame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I built this with:

```
nix-build -E 'with import (builtins.fetchTarball { url = "https://github.com/r-ryantm/nixpkgs/archive/auto-update/skypeforlinux.tar.gz"; }) { config.allowUnfree = true; }; pkgs.skypeforlinux'
```

And then tried to start it with `./result/bin/skypeforlinux` and got
```
./result/bin/skypeforlinux: error while loading shared libraries: libatk-bridge-2.0.so.0: cannot open shared object file: No such file or directory
```

Am I doing something wrong?
