From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: syncthing service fails to build
Date: Sat, 02 Feb 2019 17:22:04 +0000
Message-ID: <55091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55091
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Syncthing builds fine with `nix-shell -p syncthing`, but enabling the systemd service fails to build:

```
...
github.com/syncthing/syncthing/vendor/github.com/gogo/protobuf/gogoproto
github.com/syncthing/syncthing/lib/protocol
exit status 1
exit status 1
builder for '/nix/store/js8qh3h8qnpmmi4bh1rpyi7p99klbkxq-syncthing-1.0.0.drv' failed with exit code 1
cannot build derivation '/nix/store/m5wkj2bxyz9zhklhgslh42ygz8hbvm2v-unit-syncthing.service.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/x33mazwixag33hxmjfjxyc38c6ykg7gx-user-units.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/9s1c4mgkfh3y4gb6vj0r9ssp334dsz0z-system-units.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/hxrn9mj7r7avs1ckcasiaxpwadbhwl2z-etc.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/xilyyhag7n5hvd7257fbvfnjvfzmligd-nixos-system-leevi-19.03.git.f2a1a4e.drv': 1 dependencies couldn't be built
error: build of '/nix/store/xilyyhag7n5hvd7257fbvfnjvfzmligd-nixos-system-leevi-19.03.git.f2a1a4e.drv' failed
```

### Steps to reproduce

Enable syncthing systemd service in configuration.nix:
```
config.services.syncthing.enable = true;
```

Rebuild with `nixos-rebuild build`.

## Technical details

```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.13, NixOS, 19.03.git.eebd1a9 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - nixpkgs: `/etc/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/55091
