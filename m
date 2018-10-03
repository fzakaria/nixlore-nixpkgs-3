From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neo4j: 3.4.6 -> 3.4.7
Date: Wed, 03 Oct 2018 13:05:21 +0000
Message-ID: <47753.c426630040@nixpkgs.nixlore.dev>
In-Reply-To: <47753@nixpkgs.nixlore.dev>
References: <47753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47753#issuecomment-426630040
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47753&attempt_id=1b2e1a1e-d87d-423e-a7d1-1c8fe2e851d8)

The following builds were skipped because they don't evaluate on aarch64-linux: neo4j

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
