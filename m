From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: "nixos-rebuild boot" is broken in master: cryptsetup: error while loading shared libraries: libssl.so.1.0.0:
Date: Wed, 20 Jun 2018 14:19:07 +0000
Message-ID: <42301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42301
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In current versions of `master` @ d91c70171fb96ee42f10b2d447430b8a9cc576a8, attempts to build a system fail:

~~~
$ nix-build --no-out-link nixos -A system 
[...]
testing patched programs...
hello world
238
mdadm - v4.0 - 2017-01-09
/nix/store/lg53x3h518y1mn1k1l73agnkq77vc7pi-extra-utils/bin/cryptsetup: error while loading shared libraries: libssl.so.1.0.0: cannot open shared object file: No such file or directory
builder for '/nix/store/2bsasb69iigc1pqii597x4vx73b5qh67-extra-utils.drv' failed with exit code 127
cannot build derivation '/nix/store/gv7wldlvj7d485422j473avqiqpan1lv-stage-1-init.sh.drv': 1 dependencies couldn't be built
~~~

---
GitHub: https://github.com/NixOS/nixpkgs/issues/42301
