From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plasma-nm: fix path to mobile broadband provider file
Date: Wed, 01 Aug 2018 12:52:40 +0000
Message-ID: <44302.c409563989@nixpkgs.nixlore.dev>
In-Reply-To: <44302@nixpkgs.nixlore.dev>
References: <44302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44302#issuecomment-409563989
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44302&attempt_id=e9543de0-4e13-4846-b170-2e025b6b22be)

The following builds were skipped because they don't evaluate on x86_64-darwin: plasma-nm

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
