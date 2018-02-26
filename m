From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix.conf: create function for creating this file
Date: Mon, 26 Feb 2018 10:44:17 +0000
Message-ID: <35662.c368460419@nixpkgs.nixlore.dev>
In-Reply-To: <35662@nixpkgs.nixlore.dev>
References: <35662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35662#issuecomment-368460419
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should we factor out the generation of `nix.conf` or should we have official support for exporting `/etc/` entries from a NixOS system?

Currently I use 
```
  etcSelectPrefix = filenamePrefix: config:
    let
      nixosInstance = nixos {configuration = config;};
      selected = (pkgs.lib.filterAttrs
                           (k: v: pkgs.lib.hasPrefix filenamePrefix v.target)
                           nixosInstance.config.environment.etc);
    in (pkgs.lib.mapAttrs'
             (k: v: let source = v.source; in
                      { 
                        value = (if pkgs.lib.isString source then source else source.outPath);
                        name = v.target;
                      })
             selected);
```
and select the `nix/` prefix with a configuration containing _only_ `{ nix= {…}; }` part.
