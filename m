From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: systemd: Interactions of `restartIfChanged, reloadIfChanged, stopIfChanged` is fragile
Date: Wed, 31 Oct 2018 14:14:02 +0000
Message-ID: <49528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49528
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The following three options describe how a unit must be reloaded on `switch-to-configuration`:
```
       systemd.user.services.<name>.reloadIfChanged
           Whether the service should be reloaded during a NixOS configuration switch if its definition has changed. If enabled, the value of
           restartIfChanged is ignored.

           Type: boolean

           Default: false

           Declared by:
               <nixpkgs/nixos/modules/system/boot/systemd.nix>


       systemd.user.services.<name>.restartIfChanged
           Whether the service should be restarted during a NixOS configuration switch if its definition has changed.

           Type: boolean

           Default: true

           Declared by:
               <nixpkgs/nixos/modules/system/boot/systemd.nix>


       systemd.services.<name>.stopIfChanged
           If set, a changed unit is restarted by calling systemctl stop in the old configuration, then systemctl start in the new one. Otherwise,
           it is restarted in a single step using systemctl restart in the new configuration. The latter is less correct because it runs the
           ExecStop commands from the new configuration.

           Type: boolean

           Default: true

           Declared by:
               <nixpkgs/nixos/modules/system/boot/systemd.nix>

```
Their behaviour tightly depends on eachother. E.g. `restartIfChanged` behaves differently than documented if `stopIfChanged` is `true`, but it's `true` by default, so `restartIfChanged` never behaves as documented.
But they are not documented in the same place  (the options are not next to eachother in `man configuration.nix`).  Also, `stopIfChanged` has a bit of a deceptive name.  This makes these options hard to discover, and they can act a bit surprisingly.

## Solution:

Lets instead replace the three options with one option:
```
options.onChanged.type   = types.enum [ "reload" "restart"  "stop-and-start" ]
options.onChanged.default = "stop-and-start"
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/49528
