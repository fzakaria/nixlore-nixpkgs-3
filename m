From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xmr-stak: 2.3.0 -> 2.4.3
Date: Fri, 20 Apr 2018 05:17:19 +0000
Message-ID: <39186.c382979628@nixpkgs.nixlore.dev>
In-Reply-To: <39186@nixpkgs.nixlore.dev>
References: <39186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39186#issuecomment-382979628
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39186&attempt_id=9b7a8f91-339a-4ee6-90e5-253af82a1d96)

The following builds were skipped because they don't evaluate on x86_64-darwin: xmr-stak

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
