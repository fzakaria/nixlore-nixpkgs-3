From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sakura: 3.5.0 -> 3.6.0
Date: Mon, 07 May 2018 04:26:04 +0000
Message-ID: <40064.c386954109@nixpkgs.nixlore.dev>
In-Reply-To: <40064@nixpkgs.nixlore.dev>
References: <40064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40064#issuecomment-386954109
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40064&attempt_id=f4756d02-9114-41d5-a91e-a8834e1baadc)

The following builds were skipped because they don't evaluate on x86_64-darwin: sakura

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
