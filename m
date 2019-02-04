From: "svniemeijer" <svniemeijer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Use pyhome instead of pythonpath for uwsgi vassals
Date: Mon, 04 Feb 2019 18:11:28 +0000
Message-ID: <55221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55221
X-GitHub-Login: svniemeijer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The request is to change `pythonpath = "${pythonEnv}/${python.sitePackages}";` into `pyhome = "${pythonEnv}";`in [uwsgi.nix](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/web-servers/uwsgi.nix)

This is needed for python environments that contain .pth files. These .pth files will only be picked up if the python environment that is used for the uwsgi vassal is set as a python home.

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

  /nix/store/ial8a56ys2rswfq4j2abm3cl99li5b6p-bash-interactive-4.4-p23-dev
copying path '/nix/store/ial8a56ys2rswfq4j2abm3cl99li5b6p-bash-interactive-4.4-p23-dev' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.93, NixOS, 18.09.2097.dbb9f8818af (Jellyfish)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(root): `"nixos-18.09.2097.dbb9f8818af"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/55221
