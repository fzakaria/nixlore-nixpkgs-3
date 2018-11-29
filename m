From: "bbarker" <bbarker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Add container-user option for nixos-container run
Date: Thu, 29 Nov 2018 19:30:21 +0000
Message-ID: <51246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51246
X-GitHub-Login: bbarker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Somewhat trivial, mainly a syntax improvement, but could be important for usage if #51245 is addressed in a way that allows `nixos-container run` to be executed without `sudo`.

By default, commands are run as root, which may not be ideal for several reasons, including security.
To avoid this, it would be nice to able to do something like:
```
sudo nixos-container run <user in container> -- top
```
Instead of the current situation:
```
sudo nixos-container run <container> -- su <user in container> -c 'top'
```
## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.83, NixOS, 18.03.133379.9c96d120aa7 (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.4`
 - channels(nixos): `""`
 - channels(root): `"nixos-18.03.133379.9c96d120aa7"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/51246
