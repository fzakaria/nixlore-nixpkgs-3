From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcompris: 0.90 -> 0.91
Date: Thu, 14 Jun 2018 14:43:48 +0000
Message-ID: <42013.c397321185@nixpkgs.nixlore.dev>
In-Reply-To: <42013@nixpkgs.nixlore.dev>
References: <42013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42013#issuecomment-397321185
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42013&attempt_id=dd520b7a-d9b0-4b4a-b66e-ea5fe1f82cbd)

The following builds were skipped because they don't evaluate on x86_64-darwin: gcompris

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
