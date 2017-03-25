From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vim framework does not recognize "knownPlugins" anymore?
Date: Sat, 25 Mar 2017 16:04:50 +0000
Message-ID: <24328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24328
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When rebuilding nixos, it tells me that "vim-trailing-whitespace" is not known, though I have it in my "knownPlugins".

### Steps to reproduce

```nix
vam = {
    knownPlugins = pkgs.vimPlugins // # a plugin which is not in pkgs.vimPlugins;
    pluginDictionaries = [
        "the new plugin"
    ];
}
```

## Technical details

* System: 17.09pre102667.2839b10 (Hummingbird)
* Nix version: nix-env (Nix) 1.11.7
* Nixpkgs version: "17.09pre104379.6e0b727"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24328
