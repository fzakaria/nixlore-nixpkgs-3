From: "stefano-m" <stefano-m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NixOS 19.03: Awesome Window Manager exposes lgi incorrectly in its LUA_PATH (regression)
Date: Thu, 25 Apr 2019 21:24:26 +0000
Message-ID: <60232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60232
X-GitHub-Login: stefano-m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cc @psychon and @blueyed who might have some insights in regard

## Issue description

Since NixOS 19.03 the environment in the Awesome Window Manager exposes lgi incorrectly in its LUA_PATH (I think).

The problem was solved in NixOS 18.09 in https://github.com/NixOS/nixpkgs/commit/5465d6f7ded73a815b4ed3953f6d00d0aa563ac3 but the the code was added again in NixOS 19.03 in https://github.com/NixOS/nixpkgs/commit/17d3eb2c9af719eac3668e7b88d65eca93750b41.

It seems to me that the correct way of adding lgi to `LUA_PATH` (if at all needed) would be something like:

```nix
--prefix LUA_PATH ';'  "${lgi}/share/lua/${lua.luaversion}/?/init.lua;${lgi}/share/lua/${lua.luaversion}/?.lua"
```

This is because lgi's modules are supposed to be imported using the lgi "namespace", e.g.

```lua
lgi_enum = require('lgi.enum')  -- OK
lgi_enum = require('enum')      -- NOT OK
```

A negative side effect is that there may be name clashes with other lua modules.

I have come across this because I use a widget that has a transitive dependency on a module named `enum.lua`, and unfortunately lgi has a file with the same name that appears in the `LUA_PATH` before it, causing an error when I start Awesome. At the moment I have a rather drastic workaround where I rewrite `package.path` in my `~/.config/awesome/rc.lua` so that the correct library can be found.

### Steps to reproduce

1. Configure NixOS 19.03 with awesome and extra lua modules that have a name conflict with lgi's modules

```nix
 services.xserver = {
   windowManager = {
      awesome = {
        enable = true;
        luaModules = with pkgs.extraLuaPackages; [ # need overalys for this to work!
          dbus_proxy
          enum
          power_widget
          upower_dbus
        ];
      };
    };
};

  nixpkgs.overlays = with builtins; [
    (
      import (fetchGit {
        url = "https://github.com/stefano-m/nix-stefano-m-nix-overlays.git";
        rev = "9e489c50134b58fb9c4d14142c474ff792856146";
      })
    )
  ];
```

2. Configure `~/.config/awesome/rc.lua` to use the modules

```lua
local power = require("power_widget")
```

3. Start awesome by logging in with your display manager (I use `sddm`)
4. Observe that Awesome fails to start with  `attempt to call field 'new' (a nil value)`. In this case this is because `power_widget` transitively calls https://github.com/stefano-m/lua-upower_dbus/blob/8ef01571d13c3dd17e87e6ccec9aaccea22dd710/src/upower_dbus/init.lua#L74 `upower.enums.DeviceType = enum.new("DeviceType", DeviceType)` but lgi's `enum` module is found instead.

## Technical details
NixOS 19.03
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.36-hardened, NixOS, 19.03.172312.330b9fac600 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `"nixos-19.03.172312.330b9fac600"`
 - channels(stefano): `"unstable-19.09pre176329.d2602779281"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

awesome 4.3 (Too long)
- Compiled against Lua 5.2.4 (running with Lua 5.2)
- D-Bus support: ✔
- execinfo support: ✔
- xcb-randr version: 1.6
- LGI version: 0.9.2

---
GitHub: https://github.com/NixOS/nixpkgs/issues/60232
