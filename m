From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: allowUnfreePredicate steam not working
Date: Mon, 21 Dec 2020 10:53:02 +0000
Message-ID: <55678.c748909601@nixpkgs.nixlore.dev>
In-Reply-To: <55678@nixpkgs.nixlore.dev>
References: <55678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55678#issuecomment-748909601
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>I'm on nixos-unstable (e9158eca70ae59e73fae23be5d13d3fa0cfc78b4)
>
>Adding `steam` to /etc/nixos/configuration.nix's `environment.systemPackages` correctly shows an error telling me to add `steam` to `allowUnfreePredicate`, then `steam-original` and `steam-runtime`. So far so good.
>
>However, even after rebooting into that profile, `nix-shell -p steam` does not work:

`nix-shell` uses a different Nixpkgs config than system-wide NixOS configuration, so that's to be expected.

```
, # Fallback: The contents of the configuration file found at $NIXPKGS_CONFIG or
  # $HOME/.config/nixpkgs/config.nix.
  config ? let
      configFile = getEnv "NIXPKGS_CONFIG";
      configFile2 = homeDir + "/.config/nixpkgs/config.nix";
      configFile3 = homeDir + "/.nixpkgs/config.nix"; # obsolete
    in
      if configFile != "" && pathExists configFile then import configFile
      else if homeDir != "" && pathExists configFile2 then import configFile2
      else if homeDir != "" && pathExists configFile3 then import configFile3
      else {}
```

So you either need to use as Nixpkgs something that import Nixpkgs with your preferred config, or create a Nixpkgs config file either in the default location or in a location referenced via the environment variables.

With flakes it seemed to be a pain untill https://github.com/NixOS/nix/commit/dc4a280318650762a79447dbb299aef887f61d2e as far as I understand, not sure what is the current status of that commit, but I guess eventually it should end up inside some release.
