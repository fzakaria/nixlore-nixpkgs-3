From: "ThibaultLemaire" <ThibaultLemaire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libtcod is missing a pkgconfig declaration
Date: Thu, 10 Oct 2019 18:43:47 +0000
Message-ID: <70926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70926
X-GitHub-Login: ThibaultLemaire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd like to use `pkg-config` to discover the `libtcod` library, but it doesn't pick up anything.

**To Reproduce**
``` fish
nix-shell -p pkg-config libtcod --run 'echo $PKG_CONFIG_PATH'
```

**Expected behavior**
``` fish
❯ nix-shell -p pkg-config libtcod --run 'echo $PKG_CONFIG_PATH'
/nix/store/7wa3n1p2vd9789jdw9f7l3szdqmgc8x9-libtcod-1.5.1/lib/pkgconfig
```

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.75, NixOS, 20.03pre194293.2436c27541b (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3`
 - channels(root): `"nixos-20.03pre194293.2436c27541b, home-manager, nur"`
 - channels(█████████): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
 - libtcod
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/70926
