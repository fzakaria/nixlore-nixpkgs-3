From: "PierreR" <PierreR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Salt: local minion (master on the same host) won't accept the RSA master PK
Date: Tue, 02 May 2017 11:32:02 +0000
Message-ID: <25434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25434
X-GitHub-Login: PierreR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
On a local nixos machine, running both a salt-master and a salt-minion as root, as soon as the master accepts the minion key, the minion won't validate the master key.

The minion crashes with:
```
  File "/nix/store/xrsm7m01pba4fp8xxrz485cdb2l8208s-salt-2016.11.2/lib/python2.7/site-packages/salt/utils/rsax931.py", line 139, in __init__
    raise ValueError('invalid RSA public key')
ValueError: invalid RSA public key
```

### Steps to reproduce

- add `salt` in `environment.systemPackages`
- start the salt master as root with: salt-master 
- start salt-minion as root with: salt-minion -l debug
- accept the minion key with salt-key -a

## Technical details

* System: 17.03.1057.c545296adc (Gorilla)
* Nix version: nix-env (Nix) 1.11.8

---
GitHub: https://github.com/NixOS/nixpkgs/issues/25434
