From: "ikervagyok" <ikervagyok@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: every firefox build gets its own profile by default (FF67+)
Date: Wed, 03 Apr 2019 10:33:41 +0000
Message-ID: <58923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58923
X-GitHub-Login: ikervagyok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Every new firefox update/rebuild generates its own (new) profile. This is annoying, as we rebuild firefox whenever any of its dependencies changes. See: https://blog.nightly.mozilla.org/2019/01/14/moving-to-a-profile-per-install-architecture/

### Workaround:
Start with the profile manager `firefox -P` or with a custom profile `firefox --profile <PROFILE_PATH>`

### Steps to reproduce

configuration.nix
```
...
  environment.systemPackages = [
    pkgs.firefox-beta-bin
    ...
  ];
...
```
```
$ cd /nixpkgs
$ git pull upstream master
$ nixos-rebuild -I nixpkgs=/nixpkgs switch
$ firefox
```
## Technical details
```
nix-shell -I nixpkgs=/nixpkgs -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.0.5, NixOS, 19.09.git.5811d27 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2`
 - channels(root): `"nixos-19.03pre165037.eebd1a92637"`
 - channels(bali): `"nixos-18.03-18.03.133389.b551f89e256"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/58923
