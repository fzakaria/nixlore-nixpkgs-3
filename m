From: "bernadinm" <bernadinm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nix 1.11.15 Not Installing on Ubuntu 16.04 LTS on Azure
Date: Fri, 15 Sep 2017 19:05:40 +0000
Message-ID: <29433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29433
X-GitHub-Login: bernadinm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Attempted to install nix on Ubuntu on a VM on Azure

```bash
  "location": "westus",
  "imageReference": {
      "publisher": "Canonical",
      "offer": "UbuntuServer",
      "sku": "16.04.0-LTS",
      "version": "16.04.201606270"
  },
```
### Steps to reproduce
```
curl https://nixos.org/nix/install | sh
```


## Technical details
### Failed Attempted Workarounds

```bash
sudo apt-get update
sudo apt-get install lib32z1 lib32ncurses5
```
### Bash Errors
```bash
$ curl https://nixos.org/nix/install | sh
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  2358  100  2358    0     0   3827      0 --:--:-- --:--:-- --:--:--  3821
downloading Nix 1.11.15 binary tarball for x86_64-linux from 'https://nixos.org/releases/nix/nix-1.11.15/nix-1.11.15-x86_64-linux.tar.bz2' to '/tmp/nix-binary-tarball-unpack.LQJ2dpWNNV'...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 28.3M  100 28.3M    0     0  7716k      0  0:00:03  0:00:03 --:--:-- 7716k
performing a single-user installation of Nix...
copying Nix to /nix/store.................................
initialising Nix database...
/nix/store/b4s1gxiis1ryvybnjhdjvgc5sr1nq0ys-nix-1.11.15/bin/nix-store: error while loading shared libraries: libz.so.1: cannot open shared object file: No such file or directory
/tmp/nix-binary-tarball-unpack.LQJ2dpWNNV/unpack/nix-1.11.15-x86_64-linux/install: failed to initialize the Nix database
$
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/29433
