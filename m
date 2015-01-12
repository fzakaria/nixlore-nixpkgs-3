From: "maxxk" <maxxk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: docs: add examples of overriding attrsets and functions
Date: Mon, 12 Jan 2015 09:43:19 +0000
Message-ID: <5725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5725
X-GitHub-Login: maxxk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is it possible to override xorg packages in `packageOverrides`?

I was trying to get git version of ati driver with:

```
nixpkgs.config.packageOverrides = pkgs: {
    xorg.xf86videoati = pkgs.lib.overrideDerivation pkgs.xorg.xf86videoati (attrs: attrs // {
      name = "xf86-video-ati-7.5.99";
      src = pkgs.fetchgit {
        url = "git://anongit.freedesktop.org/xorg/driver/xf86-video-ati";
        rev = "04da199231bb3f11cf17f94574a8df05855a7b82";
        sha256 = "45a76a7019ef503617c58218ced8308ef4fa4355218596ef4d8ea7ecfcb14c5e";
      };
      preConfigure = ''
        ./autogen.sh
      '';
      buildInputs = attrs.buildInputs ++ [ pkgs.autoreconfHook pkgs.xorg.utilmacros ];
    });
};
```

but `nix-rebuild` shows an error:

``` shell
$ sudo nixos-rebuild switch --cores 8
building Nix...
error: attribute ‘libXinerama’ missing, at "/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/pkgs/development/libraries/gtk+/2.x.nix":7:27
(use ‘--show-trace’ to show detailed location information)
```

Forking nixpkgs and changing `pkgs/servers/x11/xorg/overrides.nix` instead of overriding works fine.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/5725
