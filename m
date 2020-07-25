From: "bobismijnnaam" <bobismijnnaam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Could not connect to wpa_supplicant: (nil) - re-trying
Date: Sat, 25 Jul 2020 11:39:52 +0000
Message-ID: <59959.c663845647@nixpkgs.nixlore.dev>
In-Reply-To: <59959@nixpkgs.nixlore.dev>
References: <59959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59959#issuecomment-663845647
X-GitHub-Login: bobismijnnaam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After some looking at the wpa_supplicant nix module it seems that the following line is the problem:

https://github.com/NixOS/nixpkgs/blob/63e5b23bd30cb7839aa1736a0ce940a5f787262e/nixos/modules/services/networking/wpa_supplicant.nix#L7

So the config is only written if any networks are added. In my case, I didn't add any networks, so that would explain it. After adding a network to the `networks` in my config, `/run/wpa_supplicant` appeared and the `wpa_cli` command works. For completeness, my network section in configuration.nix now looks like this:

  ```
  networking.wireless = {
    enable = true;
    userControlled = {
      enable = true;
      group = "network";
    };

    networks = {
      MyNet = {
        psk = "hunter2";
      };
    };
  };
  ```

If this is indeed the cause, then to fix this, I propose to change the condition on line 7 in wpa_supplicant to nix from `if cfg.networks != {}` to `if cfg.networks != {} || cfg.userControlled.enable || cfg.extraConfig != ""` or something similar.

Maybe it can also be documented that if none of these conditions are true, wpa_supplicant is started with the `/etc/wpa_supplicant.conf` file (I know this is the default, but it might be nice to state explicitly this default is not overwritten with some custom nixos location. But maybe I'm being a bit too pedantic here).
