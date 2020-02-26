From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wantedBy not working when used from upstream systemd units
Date: Wed, 26 Feb 2020 18:50:35 +0000
Message-ID: <81138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81138
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I've noticed on several occasions, and again with a PR https://github.com/NixOS/nixpkgs/pull/81087 which has a unit
```
# tlp - systemd startup/shutdown service
#
# Copyright (c) 2020 Thomas Koch <linrunner at gmx.net> and others.
# This software is licensed under the GPL v2 or later.

[Unit]
Description=TLP system startup/shutdown
After=multi-user.target NetworkManager.service
Before=shutdown.target
Documentation=https://linrunner.de/tlp

[Service]
Type=oneshot
RemainAfterExit=yes
ExecStart=/nix/store/42m41jbsvbc7qh25k42cdc5jf2yjsf87-tlp-1.3.1/sbin/tlp init start
ExecStop=/nix/store/42m41jbsvbc7qh25k42cdc5jf2yjsf87-tlp-1.3.1/sbin/tlp init stop

[Install]
WantedBy=multi-user.target
```
The `wantedBy` didn't do anything when it was included with `systemd.packages`.

We had to add it manually like:
```
systemd.services.tlp.wantedBy =  [ "multi-user.target" ];
```
Looking at nixpkgs, it seems like others have noticed this.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/81138
