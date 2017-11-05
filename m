From: "sjau" <sjau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: flexget - No matching distribution found for apscheduler
Date: Sun, 05 Nov 2017 07:32:57 +0000
Message-ID: <31269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31269
X-GitHub-Login: sjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Using Nixos Unstable Small, the flexget service fails to build

### Steps to reproduce

Enable flexget in your configuration
```
    # Enable flexget
    services.flexget = {
        enable = true;
        config = ''
            ${builtins.readFile /home/hyper/.flexget/config.yml}
        '';
        homeDir = "/home/hyper/.flexget";
        systemScheduler = false;
        user = "hyper";
    };
```
Use Nixos Unstable Small channel:

`nix-channel --add https://nixos.org/channels/nixos-unstable-small nixos`

Try to upgrade

`nixos-rebuild boot --upgrade`
```
Requirement already satisfied: werkzeug==0.12.2 in /nix/store/d17rn93gk50g7225kagwdm0gywsjh6lk-python2.7-Werkzeug-0.12.2/lib/python2.7/site-packages (from FlexGet==2.10.82)
Collecting apscheduler==3.3.1 (from FlexGet==2.10.82)
  Could not find a version that satisfies the requirement apscheduler==3.3.1 (from FlexGet==2.10.82) (from versions: )
No matching distribution found for apscheduler==3.3.1 (from FlexGet==2.10.82)
'/nix/store/y54m17b9w1sqv0g24g4a896q218m2ba7-busybox-1.27.2/sbin/less' -> '/nix/store/68x5sfcxfs9y8piwd6w8sfa570r62wz4-extra-utils/bin/less'
'/nix/store/y54m17b9w1sqv0g24g4a896q218m2ba7-busybox-1.27.2/sbin/link' -> '/nix/store/68x5sfcxfs9y8piwd6w8sfa570r62wz4-extra-utils/bin/link'
'/nix/store/y54m17b9w1sqv0g24g4a896q218m2ba7-busybox-1.27.2/sbin/linux32' -> '/nix/store/68x5sfcxfs9y8piwd6w8sfa570r62wz4-extra-utils/bin/linux32'
'/nix/store/y54m17b9w1sqv0g24g4a896q218m2ba7-busybox-1.27.2/sbin/linux64' -> '/nix/store/68x5sfcxfs9y8piwd6w8sfa570r62wz4-extra-utils/bin/linux64'
'/nix/store/y54m17b9w1sqv0g24g4a896q218m2ba7-busybox-1.27.2/sbin/ln' -> '/nix/store/68x5sfcxfs9y8piwd6w8sfa570r62wz4-extra-utils/bin/ln'
'/nix/store/y54m17b9w1sqv0g24g4a896q218m2ba7-busybox-1.27.2/sbin/loadfont' -> '/nix/store/68x5sfcxfs9y8piwd6w8sfa570r62wz4-extra-utils/bin/loadfont'
'/nix/store/y54m17b9w1sqv0g24g4a896q218m2ba7-busybox-1.27.2/sbin/loadkmap' -> '/nix/store/68x5sfcxfs9y8piwd6w8sfa570r62wz4-extra-utils/bin/loadkmap'
'/nix/store/y54m17b9w1sqv0g24g4a896q218m2ba7-busybox-1.27.2/sbin/logger' -> '/nix/store/68x5sfcxfs9y8piwd6w8sfa570r62wz4-extra-utils/bin/logger'
'/nix/store/y54m17b9w1sqv0g24g4a896q218m2ba7-busybox-1.27.2/sbin/login' -> '/nix/store/68x5sfcxfs9y8piwd6w8sfa570r62wz4-extra-utils/bin/login'
'/nix/store/y54m17b9w1sqv0g24g4a896q218m2ba7-busybox-1.27.2/sbin/logname' -> '/nix/store/68x5sfcxfs9y8piwd6w8sfa570r62wz4-extra-utils/bin/logname'
'/nix/store/y54m17b9w1sqv0g24g4a896q218m2ba7-busybox-1.27.2/sbin/logread' -> '/nix/store/68x5sfcxfs9y8piwd6w8sfa570r62wz4-extra-utils/bin/logread'
'/nix/store/y54m17b9w1sqv0g24g4a896q218m2ba7-busybox-1.27.2/sbin/losetup' -> '/nix/store/68x5sfcxfs9y8piwd6w8sfa570r62wz4-extra-utils/bin/losetup'
'/nix/store/y54m17b9w1sqv0g24g4a896q218m2ba7-busybox-1.27.2/sbin/lpd' -> '/nix/store/68x5sfcxfs9y8piwd6w8sfa570r62wz4-extra-utils/bin/lpd'
builder for ‘/nix/store/l7pf4mwnvzkbd0palj5p2k9y8qawwp7r-FlexGet-2.10.82.drv’ failed with exit code 1
killing process 22448
```
## Technical details

* System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)

`18.03pre118381.4068703502 (Impala)`

* Nix version: (run `nix-env --version`)

`nix-env (Nix) 1.11.15`

* Nixpkgs version: (run `nix-instantiate --eval "<nixpkgs>" -A lib.nixpkgsVersion`)

`"18.03pre119461.316de025d1"`

* Sandboxing enabled: (run `grep build-use-sandbox /etc/nix/nix.conf`)

`build-use-sandbox = false`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/31269
