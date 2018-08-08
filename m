From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sratom: 0.6.0 -> 0.6.2
Date: Wed, 08 Aug 2018 13:42:27 +0000
Message-ID: <44695.c411409657@nixpkgs.nixlore.dev>
In-Reply-To: <44695@nixpkgs.nixlore.dev>
References: <44695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44695#issuecomment-411409657
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44695&attempt_id=990aa347-44e9-4e24-9866-5b67fda12ff2)

The following builds were skipped because they don't evaluate on x86_64-darwin: sratom

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
