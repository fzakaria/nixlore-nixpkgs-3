From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.massiv: mark unbroken
Date: Sat, 14 Sep 2019 02:07:25 +0000
Message-ID: <68536.r288302640@nixpkgs.nixlore.dev>
In-Reply-To: <68536@nixpkgs.nixlore.dev>
References: <68536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68536#pullrequestreview-288302640
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

@jluttine Thanks for putting this PR together.

However, it looks like `massiv` depends on a package called `scheduler`, which also is currently marked broken.  Could you remove `scheduler` from the list of broken packages, the same way you did with `massiv`?

-------------------------------------------------------------------------------------

In case you're wondering, I was able to figure this out when I did `nix-build`:

```console
$ nix-build ./. -A haskellPackages.massiv --arg config '{ allowBroken = true; }'
these derivations will be built:
  /nix/store/b4hmydlnq3i1x0i4vw2h7qcrmnpkvdcq-scheduler-1.4.2.drv
  /nix/store/f4y46i2jma944mq82nym1w4wzqwr51fr-massiv-0.4.1.0.drv
building '/nix/store/b4hmydlnq3i1x0i4vw2h7qcrmnpkvdcq-scheduler-1.4.2.drv'...
```

You can see that it is trying to build `scheduler` as well as `massiv`.  This is a hint that `scheduler` is not in the nix binary caches.  My guess is because it was marked broken as well.  I was able to confirm this suspicion with the following command:

```console
$ $ nix-build ./. -A haskellPackages.scheduler
error: Package ‘scheduler-1.4.2’ in ./nixpkgs/pkgs/development/haskell-modules/hackage-packages.nix:204100 is marked as broken, refusing to evaluate.

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.

(use '--show-trace' to show detailed location information)
```
