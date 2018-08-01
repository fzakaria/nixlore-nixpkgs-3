From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jenkins: 2.107.3 -> 2.121.2
Date: Wed, 01 Aug 2018 13:17:40 +0000
Message-ID: <43936.c409571184@nixpkgs.nixlore.dev>
In-Reply-To: <43936@nixpkgs.nixlore.dev>
References: <43936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43936#issuecomment-409571184
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43936&attempt_id=ee6f0c55-67da-4f3a-a644-0bf05fce8f1f)

The following builds were skipped because they don't evaluate on aarch64-linux: tests.jenkins

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
