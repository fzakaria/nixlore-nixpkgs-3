From: "giorgiga" <giorgiga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/snapper: misconfigured (outdated?) service dependencies
Date: Fri, 18 Dec 2026 12:52:20 +0000
Message-ID: <604201.c7840909800@nixpkgs.nixlore.dev>
In-Reply-To: <604201@nixpkgs.nixlore.dev>
References: <604201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/604201#issuecomment-7840909800
X-GitHub-Login: giorgiga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `snapper` package does contain systemd unit definitions

```console
$ # in a nixpkgs worktree
$ nix build --file . snapper && tree result/lib/systemd/
result/lib/systemd/
└── system
    ├── snapper-boot.timer.d
    │   └── 10-snapper-sync-override.conf
    ├── snapper-timeline.timer.d
    │   └── 10-snapper-sync-override.conf
    ├── snapper-backup.service
    ├── snapper-backup.timer
    ├── snapper-boot.service
    ├── snapper-boot.timer
    ├── snapper-cleanup.service
    ├── snapper-cleanup.timer
    ├── snapperd.service
    ├── snapper-sync.service
    ├── snapper-timeline.service
    └── snapper-timeline.timer
```

and those definitions seem to be the ones used in opensuse tumbleweed (I only checkd a couple - let me know if you want me to check them all).


Should we just use those files instead of replicating them inside the nixos module?
