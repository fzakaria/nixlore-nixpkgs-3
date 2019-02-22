From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos: make symlinks in `/etc` relative (except `/etc/static`)
Date: Fri, 22 Feb 2019 00:29:46 +0000
Message-ID: <54980.c466224732@nixpkgs.nixlore.dev>
In-Reply-To: <54980@nixpkgs.nixlore.dev>
References: <54980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54980#issuecomment-466224732
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pretty sure it's this PR, but after upgrading this morning, I've been getting boot warnings on `stage-2-init` about symlinks, though it doesn't seem to break anything.

One such example:
```
Feb 22 08:09:38 nixos unknown: booting system configuration /nix/store/gsaml9lnkc0lg87253rkyhwjb3074jjj-nixos-system-nixos-19.03.git.ea44b55
Feb 22 08:09:38 nixos stage-2-init: running activation script...
Feb 22 08:09:38 nixos stage-2-init: setting up /etc...
Feb 22 08:09:38 nixos stage-2-init: /etc/fonts directory contains user files. Symlinking may fail. at /nix/store/amhpx347b7n6m2bq24siw0qq27w3np8n-setup-etc.pl line 114.
Feb 22 08:09:38 nixos stage-2-init: /etc/dbus-1 directory contains user files. Symlinking may fail. at /nix/store/amhpx347b7n6m2bq24siw0qq27w3np8n-setup-etc.pl line 114.
Feb 22 08:09:38 nixos stage-2-init: /etc/terminfo directory contains user files. Symlinking may fail. at /nix/store/amhpx347b7n6m2bq24siw0qq27w3np8n-setup-etc.pl line 114.
Feb 22 08:09:38 nixos stage-2-init: /etc/cups directory contains user files. Symlinking may fail. at /nix/store/amhpx347b7n6m2bq24siw0qq27w3np8n-setup-etc.pl line 114.
Feb 22 08:09:38 nixos stage-2-init: /etc/zoneinfo directory contains user files. Symlinking may fail. at /nix/store/amhpx347b7n6m2bq24siw0qq27w3np8n-setup-etc.pl line 114.
Feb 22 08:09:38 nixos stage-2-init: /etc/kbd directory contains user files. Symlinking may fail. at /nix/store/amhpx347b7n6m2bq24siw0qq27w3np8n-setup-etc.pl line 114.
Feb 22 08:09:38 nixos stage-2-init: /etc/systemd/system directory contains user files. Symlinking may fail. at /nix/store/amhpx347b7n6m2bq24siw0qq27w3np8n-setup-etc.pl line 114.
Feb 22 08:09:38 nixos stage-2-init: /etc/systemd/user directory contains user files. Symlinking may fail. at /nix/store/amhpx347b7n6m2bq24siw0qq27w3np8n-setup-etc.pl line 114.
Feb 22 08:09:38 nixos stage-2-init: /etc/systemd/system-generators directory contains user files. Symlinking may fail. at /nix/store/amhpx347b7n6m2bq24siw0qq27w3np8n-setup-etc.pl line 114.
Feb 22 08:09:38 nixos stage-2-init: /etc/udev/rules.d directory contains user files. Symlinking may fail. at /nix/store/amhpx347b7n6m2bq24siw0qq27w3np8n-setup-etc.pl line 114.
```
