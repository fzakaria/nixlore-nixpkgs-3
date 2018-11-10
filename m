From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] csound: 6.11.0 -> 6.12.0
Date: Sat, 10 Nov 2018 13:43:59 +0000
Message-ID: <50136.c437584745@nixpkgs.nixlore.dev>
In-Reply-To: <50136@nixpkgs.nixlore.dev>
References: <50136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50136#issuecomment-437584745
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50136&attempt_id=dec325a6-445a-4fa0-b8eb-e2cdb1a436db)

The following builds were skipped because they don't evaluate on x86_64-darwin: faust2csound, liquidwar, solfege

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
