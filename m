From: "enolan" <enolan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: matplotlib fails to install for python27 due to collision
Date: Tue, 06 Mar 2018 04:34:15 +0000
Message-ID: <36368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36368
X-GitHub-Login: enolan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

This is the same as #34223, but the fix there only applies to Python versions older than 3.3. 


### Steps to reproduce

I have added unstable as a second channel. If there's a cleaner way to do this let me know.

`
nix-shell -I nixpkgs=/nix/var/nix/profiles/per-user/enolan/channels/unstable -p 'python27.withPackages(ps: [ps.matplotlib])'`

Output is:
```
these derivations will be built:
  /nix/store/231dhrlssff3vigw8sqias3b33dwavd9-python-2.7.14-env.drv
building path(s) ‘/nix/store/c9lwjlqn07wm1x8phxsg4dqplvza68zk-python-2.7.14-env’
collision between `/nix/store/hwkkqrf5zv1y1bn4wxbndycbwh6daq3d-python2.7-backports.ssl_match_hostname-3.5.0.1/lib/python2.7/site-packages/backports/__init__.py' and `/nix/store/0s8fgwwr33wz9kws4xgpmilzhady4azf-python2.7-backports.functools_lru_cache-1.5/lib/python2.7/site-packages/backports/__init__.py'
builder for ‘/nix/store/231dhrlssff3vigw8sqias3b33dwavd9-python-2.7.14-env.drv’ failed with exit code 25
error: build of ‘/nix/store/231dhrlssff3vigw8sqias3b33dwavd9-python-2.7.14-env.drv’ failed
/run/current-system/sw/bin/nix-shell: failed to build all dependencies
```

It works correctly on 17.09.

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.85, NixOS, 17.09.3129.1dcd022f01b (Hummingbird)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.16`
 - channels(enolan): `"unstable-18.03pre130932.cc4677c36ee, nixos-17.09.3129.1dcd022f01b"`
 - channels(root): `"nixos-17.09.3129.1dcd022f01b"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/36368
