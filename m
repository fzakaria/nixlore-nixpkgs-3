From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mixxx: 2.1.4 -> 2.1.5
Date: Fri, 09 Nov 2018 17:54:17 +0000
Message-ID: <50043.c437441214@nixpkgs.nixlore.dev>
In-Reply-To: <50043@nixpkgs.nixlore.dev>
References: <50043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50043#issuecomment-437441214
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50043&attempt_id=a26789d0-622f-4d93-a4cb-9235a8741f80)

The following builds were skipped because they don't evaluate on x86_64-darwin: mixxx

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
