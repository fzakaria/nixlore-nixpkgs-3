From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-unstable channel ist stuck, hydra eval fails (too many heap sections)
Date: Sun, 13 May 2018 19:33:15 +0000
Message-ID: <40456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40456
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`nixos-unstable` channel is stuck since, for the last 5 days, every single Hydra eval of the `nixos:trunk-combined` has failed with

```
hydra-eval-jobs returned signal 6:
Too many heap sections: Increase MAXHINCR or MAX_HEAP_SECTS
```

See https://hydra.nixos.org/jobset/nixos/trunk-combined#tabs-errors (ignore the ugly `stateVersion` warnings, they're harmless). 

I have opened https://github.com/NixOS/hydra/issues/557 but I'm opening this here as well since I'm not really sure whether this is an issue with hydra, the configuration of our jobset, nixpkgs, nix, or a combination thereof.

Same thing happens for `release-18.03` as well, but only for about 50% of evals. Different settings?
Or maybe `release-combined.nix` is slowly growing too large for a monolithic eval? 

Hope that someone familiar with our Hydra infrastructure can help.

cc @vcunat @srhb

---
GitHub: https://github.com/NixOS/nixpkgs/issues/40456
