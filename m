From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mcelog: 158 -> 159
Date: Thu, 14 Jun 2018 10:53:20 +0000
Message-ID: <41992.c397254004@nixpkgs.nixlore.dev>
In-Reply-To: <41992@nixpkgs.nixlore.dev>
References: <41992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41992#issuecomment-397254004
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41992&attempt_id=32d7820e-b197-4e17-94be-b3bbaa0addd7)

The following builds were skipped because they don't evaluate on x86_64-darwin: mcelog

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
