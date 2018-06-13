From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xawtv: 3.103 -> 3.104
Date: Wed, 13 Jun 2018 15:56:10 +0000
Message-ID: <41931.c396990489@nixpkgs.nixlore.dev>
In-Reply-To: <41931@nixpkgs.nixlore.dev>
References: <41931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41931#issuecomment-396990489
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41931&attempt_id=15657d93-841d-42ac-95d8-256134f50cdf)

The following builds were skipped because they don't evaluate on x86_64-darwin: xawtv

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
