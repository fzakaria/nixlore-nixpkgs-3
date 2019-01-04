From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos/nsd: Don't override bind via nixpkgs.config
Date: Fri, 04 Jan 2019 01:06:07 +0000
Message-ID: <53365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53365
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When generating values for the `services.nsd.zones` attribute using values from `pkgs`, we'll run into an infinite recursion because the `nsd` module has a condition on the top-level definition of `nixpkgs.config`.

While it would work to push the definition a few levels down, it will still only work if we don't use bind tools for generating zones.

As far as I could see, Python support for BIND seems to be only needed for the `dnssec-*` tools, so instead of using `nixpkgs.config`, we now directly override `pkgs.bind` instead of globally in `nixpkgs`.

To illustrate the problem with a small test case, instantiating the following Nix expression from the `nixpkgs` source root will cause the mentioned infinite recursion:

```nix
(import ./nixos {
  configuration = { lib, pkgs, ... }: {
    services.nsd.enable = true;
    services.nsd.zones = import (pkgs.writeText "foo.nix" ''
      { "foo.".data = "xyz";
        "foo.".dnssec = true;
      }
    '');
  };
}).vm
```

With this change, generating zones via import-from-derivation is now possible again.

___

@pngwjpgh: Can you please check whether DNSSEC still works after this?

Cc: @hrdinka

---
GitHub: https://github.com/NixOS/nixpkgs/pull/53365
base-commit: e753bc125f23225b1fb26ab7f4819d273bf2ed49
