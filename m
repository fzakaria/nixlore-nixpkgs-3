From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/systemd: Allow to override serviceConfig
Date: Mon, 04 Jun 2018 13:44:50 +0000
Message-ID: <41446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41446
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This has been reported by @qknight in his Stack Overflow question:

https://stackoverflow.com/q/50678639

The correct way to override a single value would be to use something like this:

```nix
{ systemd.services.nagios.serviceConfig.Restart = lib.mkForce "no"; }
```

However, this doesn't work because the check is applied for the `attrsOf` type and thus the attribute values might still contain the attribute set created by `mkOverride`.

The `unitOption` type however did already account for this, but at this stage it's already too late.

So now the actual value is unpacked while checking the values of the attribute set, which should allow us to override values in `serviceConfig`.

Cc: @edolstra, @qknight

---
GitHub: https://github.com/NixOS/nixpkgs/pull/41446
base-commit: c548814b81ac93a64ae858b87ea41d4de0671624
