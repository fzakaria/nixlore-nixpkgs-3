From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: environment.gnome3.excludePackages not working?
Date: Mon, 18 Jul 2016 13:43:25 +0000
Message-ID: <17065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17065
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

After reading the documentation[1], I thought adding

```
  environment.gnome3.excludePackages = with pkgs; [
    gnome3.evolution
  ];
```

would stop nixos-rebuild from building evolution. But apparently not:

```
$ sudo nixos-rebuild -I nixpkgs=. boot -Q
building Nix...
building the system configuration...
these derivations will be built:
...
  /nix/store/9zvf3wml5zgh3gxzcj70wipsgh7x3nd9-evolution-3.18.4.drv
...
```

I looked at the implementation, and it seems excludePackages only allows excluding packages in gnome3.optionalPackages. However, evolution _is_ in gnome3.optionalPackages.

So what am I missing?

[1] https://nixos.org/nixos/manual/options.html#opt-environment.gnome3.excludePackages
## Technical details
- System: NixOS: 16.03.git.a0c4a3a (Emu)
- Nix version: 1.11.2
- Nixpkgs version: a0c4a3a

---
GitHub: https://github.com/NixOS/nixpkgs/issues/17065
