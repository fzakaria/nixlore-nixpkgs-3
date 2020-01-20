From: "bdesham" <bdesham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] weechat: allow specifying dicts for spellchecking
Date: Mon, 20 Jan 2020 18:14:16 +0000
Message-ID: <38393.c576383829@nixpkgs.nixlore.dev>
In-Reply-To: <38393@nixpkgs.nixlore.dev>
References: <38393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38393#issuecomment-576383829
X-GitHub-Login: bdesham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In case it’s useful to anyone else, here’s a way to get this same kind of customizability for WeeChat and Aspell without patching nixpkgs. Add a section like the following to the `packageOverrides` in your `config.nix`:

```nix
{ pkgs }:

{
  packageOverrides = pkgs: rec {

    weechat = let
      aspell = pkgs.aspellWithDicts (dicts:
        with dicts; [ en en-computers en-science ]
      );
    in (pkgs.weechat.overrideAttrs (oldAttrs: {
      buildInputs = (oldAttrs.buildInputs or []) ++ [ aspell ];
    })).override {
      configure = { availablePlugins, ... }: {
        init = ''
          /set env ASPELL_CONF "dict-dir ${aspell}/lib/aspell"
        '';
      };
    };

  };
}
```

This example selects the `en`, `en-computers`, and `en-science` dictionaries from Aspell.
