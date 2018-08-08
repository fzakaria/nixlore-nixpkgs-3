From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtile: 0.11.1 -> 0.12.0
Date: Wed, 08 Aug 2018 10:23:46 +0000
Message-ID: <44702.c411359683@nixpkgs.nixlore.dev>
In-Reply-To: <44702@nixpkgs.nixlore.dev>
References: <44702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44702#issuecomment-411359683
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44702&attempt_id=df04dd8a-2c3b-4d24-8127-67bce1481a5d)

The following builds were skipped because they don't evaluate on x86_64-darwin: qtile

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
