From: "deepfire" <deepfire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unexpected binary substitution of a leaf package with binary caches disabled
Date: Fri, 25 Mar 2016 15:24:29 +0000
Message-ID: <14201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14201
X-GitHub-Login: deepfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Kernel: 4.4.4
- System: 16.09.git.c801cd1 (Emu)
- Nix version: nix-env (Nix) 1.10
- Nixpkgs version: recent-ish closure-size
## Describe your issue here

I have binary caches disabled, yet 'dmenu' (a minimalistic menu bar) was upgraded by binary substitution.

```
[root@andromedae:~]# grep Cache /etc/nixos/configuration.nix
  nix.binaryCaches = [];
  nix.trustedBinaryCaches = [];

[deepfire@andromedae:~]$ nix-env -i dmenu
installing ‘dmenu-4.6’
these paths will be fetched (0.01 MiB download, 0.04 MiB unpacked):
  /nix/store/grzrmfi5h0k5a5y0qvs5pmi2nnx8bfxs-dmenu-4.6
fetching path ‘/nix/store/grzrmfi5h0k5a5y0qvs5pmi2nnx8bfxs-dmenu-4.6’...

*** Downloading ‘https://cache.nixos.org/nar/07dkrgj80g1268nhfb5zx5mbq2vw61vf72flhwq01v1hj8c8rgyj.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/grzrmfi5h0k5a5y0qvs5pmi2nnx8bfxs-dmenu-4.6’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 14556  100 14556    0     0    97k      0 --:--:-- --:--:-- --:--:--   98k

building path(s) ‘/nix/store/64yqbzyr6c34ms5pxaj2yp2p2c0d422c-user-environment’
created 13025 symlinks in user environment
```
### Expected result

Dmenu built from source.
### Steps to reproduce

Unknown.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/14201
