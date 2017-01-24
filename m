From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `zfs-mount.service` doesn't have the correct dependencies
Date: Tue, 24 Jan 2017 12:29:45 +0000
Message-ID: <21929.c274790734@nixpkgs.nixlore.dev>
In-Reply-To: <21929@nixpkgs.nixlore.dev>
References: <21929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21929#issuecomment-274790734
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm also running NixOS 16.09 but I'm not seeing this issue:

```
# systemctl show zfs-mount.service | egrep "(Before|After)="
Before=local-fs.target
After=system.slice systemd-journald.socket systemd-modules-load.service systemd-remount-fs.service systemd-udev-settle.service zfs-import.target
```

## Technical details
* System: NixOS 16.09
* Nix version: 1.11.6
* Nixpkgs version: 16.09.1515.89c567c
