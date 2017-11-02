From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pavucontrol-qt: use libsForQt5.callPackage
Date: Thu, 02 Nov 2017 04:06:27 +0000
Message-ID: <31009.rc148439461@nixpkgs.nixlore.dev>
In-Reply-To: <31009.patch.e18cdf0f46df@nixpkgs.nixlore.dev>
References: <31009@nixpkgs.nixlore.dev> <31009.patch.e18cdf0f46df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31009#discussion_r148439461
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/lxqt/default.nix b/pkgs/desktops/lxqt/default.nix
> @@ -45,7 +45,7 @@ let
>      lxqt-qtplugin = callPackage ./core/lxqt-qtplugin { };
>      lxqt-session = callPackage ./core/lxqt-session { };
>      lxqt-sudo = callPackage ./core/lxqt-sudo { };
> -    pavucontrol-qt = callPackage ./core/pavucontrol-qt { };
> +    pavucontrol-qt = pkgs.qt5.callPackage ./core/pavucontrol-qt { };

As mentioned by @yegortimoshenko, this should be: 
```libsForQt5.callPackage ./core/pavucontrol-qt { };```
