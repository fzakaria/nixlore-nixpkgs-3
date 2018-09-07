From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] geant4 overhaul
Date: Fri, 07 Sep 2018 15:48:57 +0000
Message-ID: <46019.c419482446@nixpkgs.nixlore.dev>
In-Reply-To: <46019@nixpkgs.nixlore.dev>
References: <46019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46019#issuecomment-419482446
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46019&attempt_id=1d649a6d-82c0-4b14-a6bd-542c449fce07)

The following builds were skipped because they don't evaluate on x86_64-darwin: g4py, geant4

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
