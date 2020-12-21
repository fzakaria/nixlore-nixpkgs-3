From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: allowUnfreePredicate steam not working
Date: Mon, 21 Dec 2020 10:42:10 +0000
Message-ID: <55678.c748905054@nixpkgs.nixlore.dev>
In-Reply-To: <55678@nixpkgs.nixlore.dev>
References: <55678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55678#issuecomment-748905054
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm on nixos-unstable (e9158eca70ae59e73fae23be5d13d3fa0cfc78b4)

Adding `steam` to /etc/nixos/configuration.nix's `environment.systemPackages` correctly shows an error telling me to add `steam` to `allowUnfreePredicate`, then `steam-original` and `steam-runtime`. So far so good.

However, even after rebooting into that profile, `nix-shell -p steam` does not work:

```
error: Package ‘steam’ in /home/aengelen/nixpkgs/pkgs/games/steam/steam.nix:34 has an unfree license (‘unfreeRedistributable’), refusing to evaluate.

a) To temporarily allow unfree packages, you can use an environment variable
   for a single invocation of the nix tools.

     $ export NIXPKGS_ALLOW_UNFREE=1

b) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

Alternatively you can configure a predicate to whitelist specific packages:
  { nixpkgs.config.allowUnfreePredicate = pkg: builtins.elem (lib.getName pkg) [
      "steam"
    ];
  }

c) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.

(use '--show-trace' to show detailed location information)
```

(even though running steam works find outside of nix-shell).
