From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clickhouse: 18.12.17 -> 18.14.9
Date: Sat, 10 Nov 2018 09:17:38 +0000
Message-ID: <50147.c437570290@nixpkgs.nixlore.dev>
In-Reply-To: <50147@nixpkgs.nixlore.dev>
References: <50147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50147#issuecomment-437570290
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50147&attempt_id=eb36f0aa-efbb-43a3-a084-2e6df5f4ae8b)

The following builds were skipped because they don't evaluate on x86_64-darwin: clickhouse

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
