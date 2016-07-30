From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syncthing service: add syncthing-inotify
Date: Sat, 30 Jul 2016 04:19:53 +0000
Message-ID: <17320.c236340708@nixpkgs.nixlore.dev>
In-Reply-To: <17320@nixpkgs.nixlore.dev>
References: <17320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17320#issuecomment-236340708
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI, this is not my decision, but this is what I would do:

Split this PR into 2:
1. the package definition for syncthing-inotify (so we can get it upstream while we sort out the nixos module issue)
2. the nixos service module.

My personal preference is for @rnhmjoj's nixos module - it's cleaner.

Secondly, upstream syncthing and syncthing-inotify both carry their own systemd service files, so instead of manually defining all the services here, we should instead use those like this:

```
config.systemd.packages = [ cfg.package ];
```

For reference, have a look here: https://github.com/peterhoeg/nixpkgs/blob/iio/nixos/modules/hardware/sensor/iio.nix

This way we only have to override a few parts of the service definitions and can simply piggyback on any work that happens upstream.
