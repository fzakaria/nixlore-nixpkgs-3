From: "lihop" <lihop@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] firefox sync-server service: make path to paster executable absolute
Date: Sun, 12 Jul 2015 08:44:40 +0000
Message-ID: <8762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8762
X-GitHub-Login: lihop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The systemd service fails because the path to the paster executable is not absolute:

```
[/nix/store/2g3a3d09pwjlih4llad2lcymjd78szzk-unit-syncserver.service/syncserver.service:13] Executable path is not absolute, ignoring: paster serve /nix/store/r9r63q9lfhib4h5i8kvc4jg6sb4ap6l7-syncserver.ini
syncserver.service lacks both ExecStart= and ExecStop= setting. Refusing.
```

The service works after making the path to the paster executable absolute. Tested on nixos-unstable.

cc @nbp

---
GitHub: https://github.com/NixOS/nixpkgs/pull/8762
base-commit: 452745d5abde81ae295e71b6c67d15e1fd1f8bd3
