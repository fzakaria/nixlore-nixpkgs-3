From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netsniff-ng: 0.6.4 -> 0.6.5
Date: Wed, 03 Oct 2018 13:42:43 +0000
Message-ID: <47758.c426642043@nixpkgs.nixlore.dev>
In-Reply-To: <47758@nixpkgs.nixlore.dev>
References: <47758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47758#issuecomment-426642043
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47758&attempt_id=9fa80fab-3f35-4f40-925b-afe57d911bf5)

The following builds were skipped because they don't evaluate on x86_64-darwin: netsniff-ng

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
