From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] nixos/xserver: add option to install custom xkb layouts
Date: Wed, 03 Oct 2018 14:33:25 +0000
Message-ID: <47764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47764
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
I have found no way to add a custom keyboard layout to xkb declaratively from nixos configuration.
I wrote this module based on a blog [post](http://stesie.github.io/2018/09/nixos-custom-keyboard-layout-revisited) and it's working as intended so far. See also #31138.

The usage is as follows:
``` 
  services.xserver = {  
    layout = "rn";
    extraLayouts.rn = {
      description = "US with alt-gr, greek, math and other simbols";
      languages = [ "eng" "ita" ];
      filepath = /home/rnhmjoj/.config/xkb/symbols/rn;
    };
  };
```

It works by patching various packages so I'm not sure if this is acceptable.

###### Things done
- [x] Test in a NixOS VM
- [x] Test more than one layout
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/47764
base-commit: f7579996c712b52aca134beb53f6a333f91a429f
