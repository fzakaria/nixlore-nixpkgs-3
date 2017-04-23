From: "jmitchell" <jmitchell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS manual: docbook schema configuration uses missing path
Date: Sun, 23 Apr 2017 17:38:51 +0000
Message-ID: <24959.c296464085@nixpkgs.nixlore.dev>
In-Reply-To: <24959@nixpkgs.nixlore.dev>
References: <24959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24959#issuecomment-296464085
X-GitHub-Login: jmitchell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is docbook5 in the list when you run `nixos-option environment.systemPackages | grep --color docbook5`?

Yes, but even so the `/run/current-system/sw/share` directory still has no `xml` directory. Steps to ensure my environment is properly cleaned and set up to have `docbook5` in the configured system packages.

1. `nix-env -e docbook5`
2. removed `pkgs.docbook5` from `environment.systemPackages`
3. `nix-collect-garbage`
4. confirmed your suggested command returns nothing
5. added `pkgs.docbook5` back to configured `environment.systemPackages` and run `nixos-rebuild switch`
6. ran your command again and saw `"/nix/store/vv6pg515z9n70drggdpc9h04aw6zmlv5-docbook5-5.0"` in the output
7. confirmed `"/nix/store/vv6pg515z9n70drggdpc9h04aw6zmlv5-docbook5-5.0/share/xml/docbook-5.0/rng/docbookxi.rnc` exists, but `/run/current-system/sw/share/xml` doesn't.
