From: "NicolasPetton" <NicolasPetton@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gdm does not follow the xserver keymap attributes
Date: Wed, 30 Mar 2016 16:48:16 +0000
Message-ID: <14318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14318
X-GitHub-Login: NicolasPetton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- System: nixos-unstable
- Nix version: 1.11.2

After setting up the xserver like the following

```
services.xserver.enable = true;
services.xserver.layout = "us";
services.xserver.xkbVariant = "colemak";
```

And running `nixos-rebuild switch && reboot`, GDM is still using the US Querty layout, while it should be using Colemak instead.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/14318
