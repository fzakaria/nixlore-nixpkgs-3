From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Configuration file formats for JSON, INI, YAML and TOML
Date: Wed, 15 Jan 2020 17:16:23 +0000
Message-ID: <75584.c574761955@nixpkgs.nixlore.dev>
In-Reply-To: <75584@nixpkgs.nixlore.dev>
References: <75584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75584#issuecomment-574761955
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I now changed it to allow built-time conversions and was able to add a toml type and generator because of this. Also moved the `empty` and `get` functions outside the formats to reduce duplication. A module using this now looks like this:

```nix
{ lib, config, pkgs, ... }:
let
  format = lib.formats.toml;
in {
  options.settings = lib.mkOption {
    type = format.type;
    default = {};
  };

  config = {
    settings.foo.bar = lib.formats.empty;
    settings.bar.foo = "test${lib.formats.get "nothing" config.settings.foo.bar}";
    environment.etc.test.source = format.generate pkgs "config.toml" config.settings;
  };
}
```
