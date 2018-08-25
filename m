From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjdk10: add darwin support
Date: Sat, 25 Aug 2018 16:09:47 +0000
Message-ID: <45575.c415979476@nixpkgs.nixlore.dev>
In-Reply-To: <45575@nixpkgs.nixlore.dev>
References: <45575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45575#issuecomment-415979476
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45575&attempt_id=d3f55257-c1a4-4dd0-a9f9-7a0bc1d45e59)

The following builds were skipped because they don't evaluate on aarch64-linux: openjdk10

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
