From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Add a guard to prevent `NIXPKGS_CONFIG` from leaking into `nixos-rebuild`/hydra farm builds
Date: Wed, 04 May 2016 20:09:30 +0000
Message-ID: <15230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15230
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Suggestion: In https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/default.nix#L57 …

``` nix
      configExpr =
        if config_ != null then config_
        else if configFile != "" && pathExists configFile then import (toPath configFile)
        else if homeDir != "" && pathExists configFile2 then import (toPath configFile2)
        else {};
```

… `config == null` can make `~/.nixpkgs/config.nix` silently leak into `nixos-rebuild`. I noticed it because I had a parse error in `~/.nixpkgs/config.nix` but would otherwise not have.

I think it would be a good check to set some kind of throw trap that would make evaluation fail if `config == null` on build farm.

See #15225 for an example of how this issue can bite.

cc @aszlig @kmicu @edolstra

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15230
