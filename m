From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Scripted network doesn't bring bridges up
Date: Sat, 10 Nov 2018 20:11:58 +0000
Message-ID: <50208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50208
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

```
networking.bridges.arian.interfaces = {};
```

```
nixos-rebuild switch
```

Expected behaviour:  the bridge named `arian` appears in `ip link`

Actual behaviour:  The bridge doesn't appear

Manually restarting `network-setup.service` or _rebooting_ does cause the bridge to come up!



## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/50208
