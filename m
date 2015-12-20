From: "glaebhoerl" <glaebhoerl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: teamviewer hash mismatch
Date: Sun, 20 Dec 2015 01:41:15 +0000
Message-ID: <11840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11840
X-GitHub-Login: glaebhoerl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After adding `services.teamviewer.enable = true;` to `configuration.nix`, when trying `nixos-rebuild switch` I get:

```
output path ‘/nix/store/40hxq02a8wv6d508yrb51l83kc47nrlc-teamviewer_amd64.deb’ should have sha256 hash ‘10risay1a5a85ijbjaz2vxqbfxygpxslvh0dvzz32k988hr9p1gk’, instead has ‘0j4al1wns22aaxn78s1c99kxxvkffi8lpdqk780h0nx2g4vcj96n’
cannot build derivation ‘/nix/store/vkkvxnlfnmlckc4jbr3b5j68b08a1bfi-teamviewer-10.0.37742.drv’: 1 dependencies couldn't be built
```

I'm on the 15.09 channel and have done `nix-channel --update`.

```
# nixos-version 
15.09.706.45128de (Dingo)
```

(Also, with apologies for the unrelated question: `nix-env -qaP --description | grep -i teamviewer` returns zero results. Is enabling the service the only way to install it? Do I need to pass some special flags for `nix-env` to find it? I do have `nixpkgs.config.allowUnfree = true;`.)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/11840
