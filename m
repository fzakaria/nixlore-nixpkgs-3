From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: glibc: error nixops deploy
Date: Tue, 11 Feb 2020 17:51:18 +0000
Message-ID: <79849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79849
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Error deploy virtual machines with nixops:
```
vm01-web.> error: Traceback (most recent call last):
  File "/nix/store/q8mf0lbfmivwhi81aj8pxc6xr9130jvp-nixops-1.7/lib/python2.7/site-packages/nixops/deployment.py", line 743, in worker
    raise Exception("unable to activate new configuration (exit code {})".format(res))
Exception: unable to activate new configuration (exit code 1)
```
nix-shell -p nix-info --run "nix-info -m"
```
these paths will be fetched (0.05 MiB download, 0.28 MiB unpacked):
  /nix/store/bgpkj0876waccxc1vrxj76b9kvvv21hd-bash-interactive-4.4-p23-dev
copying path '/nix/store/bgpkj0876waccxc1vrxj76b9kvvv21hd-bash-interactive-4.4-p23-dev' from 'https://cache.nixos.org'...
bash: symbol lookup error: /nix/store/y9zg6ryffgc5c9y67fcmfdkyyiivjzpj-glibc-2.27/lib/libpthread.so.0: undefined symbol: __libc_vfork, version GLIBC_PRIVATE
```
Nix-channels - https://nixos.org/channels/nixos-unstable-small

---
GitHub: https://github.com/NixOS/nixpkgs/issues/79849
