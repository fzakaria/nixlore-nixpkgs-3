From: "alexeymuranov" <alexeymuranov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Matplotlib for Python 3.7 fails to install with a failure in building `hypothesis`
Date: Tue, 11 Dec 2018 13:24:03 +0000
Message-ID: <51869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51869
X-GitHub-Login: alexeymuranov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Trying to install `matplotlib` Python 3.7 package using `python37.withPackages` fails with the errors:
```
builder for '/nix/store/nbsllv0ycb2y6l96r6i9diid14g9j7d7-python3.7-hypothesis-3.66.2.drv' failed with exit code 1
cannot build derivation '/nix/store/w79pzg6vcyaijy810yn2lq4yz432k667-python3.7-chardet-3.0.4.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/6dkal43376zvw6379avifkky1xazg48x-python3.7-cryptography-2.3.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/k8cmqw0n4w0w1jy10rz65ffwa8qvy232-python3.7-requests-2.19.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/22902ljxwwbsnyrby3g7zhxbnd2445d7-python3.7-Sphinx-1.7.8.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/ma388i519l3w3vnzxmss44wc00nck111-python3.7-matplotlib-2.2.3.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/1sqc6mv62klhlpkaankj9b6qw414lxvy-python3-3.7.1-env.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/zyxypy9pfqgs278gy33iv94mdiscj4ng-system-path.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/b7qd3lnawv4mg6rwr4wa5z7kywnv6f7w-nixos-system-Alexey-BU403UA-NixOS-18.09.1636.b144dfa3b27.drv': 1 dependencies couldn't be built
error: build of '/nix/store/b7qd3lnawv4mg6rwr4wa5z7kywnv6f7w-nixos-system-Alexey-BU403UA-NixOS-18.09.1636.b144dfa3b27.drv' failed
```

Is this related to #46875?

### Steps to reproduce

Put the following into `/etc/nixos/configuration.nix` on NixOS:
```nix
{ # ...
  environment.systemPackages = [ # ...
    (pkgs.python37.withPackages (ps: [ps.matplotlib]))
  ];
}
```
and execute `nixos-rebuild boot`.

## Technical details

```console
# nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.8, NixOS, 18.09.1636.b144dfa3b27 (Jellyfish)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(alexey): `"nixos-17.03-17.03.1949.78e9665b48f, nixos-17.09-17.09.3238.e984f9e48e1"`
 - channels(root): `"nixos-18.09.1636.b144dfa3b27"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/51869
