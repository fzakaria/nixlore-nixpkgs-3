From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdgmenumaker: 1.4 -> 1.5
Date: Wed, 03 Oct 2018 07:27:42 +0000
Message-ID: <47708.c426538115@nixpkgs.nixlore.dev>
In-Reply-To: <47708@nixpkgs.nixlore.dev>
References: <47708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47708#issuecomment-426538115
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47708&attempt_id=640d6dda-9a3b-4761-82a3-ab2b67649981)

The following builds were skipped because they don't evaluate on x86_64-darwin: xdgmenumaker

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
