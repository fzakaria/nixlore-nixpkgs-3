From: "chrissound" <chrissound@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos.vimPlugins.youcompleteme fails to start server
Date: Sun, 07 Jun 2020 23:09:57 +0000
Message-ID: <83977.c640293771@nixpkgs.nixlore.dev>
In-Reply-To: <83977@nixpkgs.nixlore.dev>
References: <83977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83977#issuecomment-640293771
X-GitHub-Login: chrissound
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That does not seem to be the case:
```
nix-shell -p ycmd --run python3
Python 3.9.0a3 (default, Jan 24 2020, 21:42:57) 
[GCC 9.2.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> import ycm_core
Traceback (most recent call last):
  File "<stdin>", line 1, in <module>
ModuleNotFoundError: No module named 'ycm_core'
```
Strange, I don't actually see what is responsible for bringing in the python module though. Everything seems to be correct in https://github.com/NixOS/nixpkgs/blob/7a411e7ad673a2cd87d125a49aa38dbc0e6c1785/pkgs/development/tools/misc/ycmd/default.nix otherwise.
