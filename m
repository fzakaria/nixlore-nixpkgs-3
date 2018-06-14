From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libndp: 1.6 -> 1.7
Date: Thu, 14 Jun 2018 13:21:16 +0000
Message-ID: <42003.c397293776@nixpkgs.nixlore.dev>
In-Reply-To: <42003@nixpkgs.nixlore.dev>
References: <42003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42003#issuecomment-397293776
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42003&attempt_id=2b04387d-47b7-4422-8eac-b2052e6cf0a3)

The following builds were skipped because they don't evaluate on x86_64-darwin: libndp

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
