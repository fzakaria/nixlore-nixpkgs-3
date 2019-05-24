From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jack module: init
Date: Fri, 24 May 2019 18:57:45 +0000
Message-ID: <57712.c495754724@nixpkgs.nixlore.dev>
In-Reply-To: <57712@nixpkgs.nixlore.dev>
References: <57712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57712#issuecomment-495754724
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Infinisil Thank you for review! Could you please tell me more about moving defaults to config?
What if user wants to drop these defaults? Should he use `lib.mkForce` then?
I personally keep defaults with `options` like this
```nix
  services.xserver.windowManager.i3.extraPackages = with pkgs;
    options.services.xserver.windowManager.i3.extraPackages.default ++ [ spectacle ];

  programs.sway.extraPackages = with pkgs;
    options.programs.sway.extraPackages.default ++ [ qt5.qtwayland grim ];
```
Just can't conclude which approach is better:
- to set defaults in config, so user likely needs `mkForce` if he wants to overwrite them
- or to set defaults in options and let user use `options...default` is he wants to extend defaults
