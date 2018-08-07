From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Cassandra version bumps
Date: Tue, 07 Aug 2018 16:13:58 +0000
Message-ID: <44615.c411113722@nixpkgs.nixlore.dev>
In-Reply-To: <44615@nixpkgs.nixlore.dev>
References: <44615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44615#issuecomment-411113722
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44615&attempt_id=98a31bfd-8b6e-41d5-9fc3-759e85033032)

The following builds were skipped because they don't evaluate on aarch64-linux: cassandra_3_0, cassandra_3_11, cassandra_2_1, cassandra_2_2

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
