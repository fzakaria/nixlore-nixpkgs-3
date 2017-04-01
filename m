From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Can not have flake8 and ipython in the same python env
Date: Sat, 01 Apr 2017 00:24:09 +0000
Message-ID: <24517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24517
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Trying to install python env with flake8 and ipython in NixOS unstable fails:
```
building path(s) ‘/nix/store/ija4agg1iyf7541y56pdgxfmkxbf34v2-python-2.7.13-env’
collision between `/nix/store/12kp93bhx28ii1713p3xz9g0naz1hd3k-python2.7-configparser-3.5.0/lib/python2.7/site-packages/backports/__init__.py' and `/nix/store/nn8chrxk6dk2k6css8x7v171ry8kw6js-python2.7-backports.shutil_get_terminal_size-1.0.0/lib/python2.7/site-packages/backports/__init__.py'
builder for ‘/nix/store/16jjbk3kg1b1yd6q48pvj7i6zygi0kyp-python-2.7.13-env.drv’ failed with exit code 25
```

### Steps to reproduce

1. Upgrade NixOS unstable to `nixos-17.09pre104652.08c87ee`
2. Append `[(pkgs.pythonFull.withPackages (ps: with ps; [flake8 ipython]))]` to `environment.systemPackages` and try to switch.

## Technical details

* System: 17.09.git.72a18ef (this is 08c87ee with a few irrelevant commits on top)
* Nix version: 1.11.8
* Nixpkgs version: 17.09.git.72a18efebaM

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24517
