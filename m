From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: openvswitch: ovsdb-tool does not use the correct config file
Date: Mon, 09 Jul 2018 09:43:03 +0000
Message-ID: <43249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43249
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

On unstable, when trying to run ovsdb-tool, it looks in the wrong folder (instead of /var/db/openvswitch/conf.db according to nixos/modules/virtualisation/openvswitch.nix )
```
ovsdb-tool show-log                                                                                                                          ~
ovsdb-tool: I/O error: /nix/store/3sl6zxky653wbc63y1fscyp2iijas7i3-openvswitch-2.9.2/etc/openvswitch/conf.db: open failed (No such file or directory)
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/43249
