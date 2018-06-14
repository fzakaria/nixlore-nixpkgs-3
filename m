From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bibutils: 6.3 -> 6.5
Date: Thu, 14 Jun 2018 20:46:34 +0000
Message-ID: <42041.c397432883@nixpkgs.nixlore.dev>
In-Reply-To: <42041@nixpkgs.nixlore.dev>
References: <42041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42041#issuecomment-397432883
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42041&attempt_id=5b7da8b0-1513-423f-acf0-6bc66d2f43e1)

The following builds were skipped because they don't evaluate on x86_64-darwin: bibutils

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
