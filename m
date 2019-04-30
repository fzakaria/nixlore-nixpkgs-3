From: "endgame" <endgame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arandr: 0.1.9 -> 0.1.10
Date: Tue, 30 Apr 2019 04:35:28 +0000
Message-ID: <60456.c487818876@nixpkgs.nixlore.dev>
In-Reply-To: <60456@nixpkgs.nixlore.dev>
References: <60456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60456#issuecomment-487818876
X-GitHub-Login: endgame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried building a shell with:
```
nix-shell -E '(with import (builtins.fetchTarball { url = "https://github.com/r-ryantm/nixpkgs/archive/auto-update/arandr.tar.gz"; }) {}; pkgs.mkShell { nativeBuildInputs = [pkgs.arandr]; })'
```
And received the following error, which also happens if I `nix-build` it and try to run the thing through `./result/bin/arandr`:
```
[nix-shell:~]$ arandr
Traceback (most recent call last):
  File "/nix/store/9j259w4rr3ljqlwgqydvaamfgi8j10yp-arandr-0.1.10/bin/.arandr-wrapped", line 42, in <module>
    from screenlayout.gui import main
  File "/nix/store/9j259w4rr3ljqlwgqydvaamfgi8j10yp-arandr-0.1.10/lib/python2.7/site-packages/screenlayout/gui.py", line 27, in <module>
    import gi
ImportError: No module named gi
```
