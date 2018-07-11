From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] folly: 2018.06.25.00 -> 2018.07.09.00
Date: Wed, 11 Jul 2018 12:14:14 +0000
Message-ID: <43343.c404147582@nixpkgs.nixlore.dev>
In-Reply-To: <43343@nixpkgs.nixlore.dev>
References: <43343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43343#issuecomment-404147582
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43343&attempt_id=24aa450f-4252-47d0-bcaa-e1f397e84d82)

The following builds were skipped because they don't evaluate on x86_64-darwin: folly

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
