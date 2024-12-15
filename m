From: "Grraahaam" <Grraahaam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [WIP] nixos: add environment.gnome3.enableExtensions
Date: Sun, 15 Dec 2024 08:51:05 +0000
Message-ID: <46433.c2543564256@nixpkgs.nixlore.dev>
In-Reply-To: <46433@nixpkgs.nixlore.dev>
References: <46433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46433#issuecomment-2543564256
X-GitHub-Login: Grraahaam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I still think it's valuable to have a simple interface. Why not turn your code above into a NixOS module with environment.gnom3.enableExtensions = [ ... ] interface?

I agree that having something easier could help.

I have a working local module for this. The config path seems to be `environment.gnome.<key>` now (e.g. [`excludePackages`](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/x11/desktop-managers/gnome.nix#L194)).

I'm wondering if I should also add up a module similar to what home-manager does with `dconf.settings`, and use UUID as keys (or something easier to map an extension to its settings, or keep the `dconf` way), in order to avoid to write the long `programs.dconf.profiles.user.databases.settings` + `dconf` keys, something like :
```nix
environment.gnome.extensionsSettings = {
  pkgs.gnomeExtensions.system-monitor.extensionUuid = {
    key = "value";
  };
  pkgs.gnomeExtensions.user-themes.extensionUuid = {
    key = "value";
  };
};
```
@jtojnar Do you think `enableExtensions` and potentially `extensionsSettings` are interesting? If yes I'll continue and open another PR
