From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages.postgrest broken
Date: Wed, 08 Apr 2020 01:48:07 +0000
Message-ID: <81801.c610705788@nixpkgs.nixlore.dev>
In-Reply-To: <81801@nixpkgs.nixlore.dev>
References: <81801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81801#issuecomment-610705788
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@robx The current state of the `haskell-updates` branch is that it still has postgrest-6.0.2:

```console
$ cd /some/path/to/nixpkgs/
$ git checkout haskell-updates
$ nix repl ./.
nix-repl> haskellPackages.postgrest
error: Package ‘postgrest-6.0.2’ in pkgs/development/haskell-modules/hackage-packages.nix:193127 is marked as broken, refusing to evaluate.

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.
```

If you wait a day or so, it should be automatically updated to see the latest version of postgrest.

However, it appears that postgrest is marked broken.  It will not be marked unbroken automatically, so please send a PR doing so:

https://discourse.nixos.org/t/video-tutorial-how-to-fix-broken-haskell-packages-in-nix/3968
