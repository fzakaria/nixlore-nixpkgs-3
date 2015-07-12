From: "sorokin" <sorokin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: which is missing in steam-chroot-env
Date: Sun, 12 Jul 2015 09:27:07 +0000
Message-ID: <8766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8766
X-GitHub-Login: sorokin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

steam-chroot-env doesn't contains which command (I use 20ab4027da00019de2c2df5fb97f6dd1ae82de17):

```
[ivan@nixos:~/d/nixpkgs]$ sudo init-steam-chrootenv 
[ivan@nixos:~/d/nixpkgs]$ sudo mount-steam-chrootenv 
[ivan@nixos:~/d/nixpkgs]$ load-steam-chrootenv 
steam-chrootenv:ivan@nixos:/$ which
bash: which: command not found
```

There are games that use this command in a start script (e.g. FTL):

```
[ivan@nixos:~/.local/share/Steam/steamapps/common/FTL Faster Than Light/data]$ head -n 5 FTL
#!/bin/sh


here="$(dirname "$(readlink -f "$(which "$0")")")"
there="$(pwd)"
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/8766
