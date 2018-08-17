From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neo4j: 3.4.1 -> 3.4.5
Date: Fri, 17 Aug 2018 05:02:12 +0000
Message-ID: <45187.c413758278@nixpkgs.nixlore.dev>
In-Reply-To: <45187@nixpkgs.nixlore.dev>
References: <45187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45187#issuecomment-413758278
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45187&attempt_id=681ca066-ef95-42dc-aa1f-3b7d91f6ebd4)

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
