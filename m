From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.RPostgres: fix configure paths and includes
Date: Mon, 10 Sep 2018 03:14:07 +0000
Message-ID: <46445.c419775549@nixpkgs.nixlore.dev>
In-Reply-To: <46445@nixpkgs.nixlore.dev>
References: <46445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46445#issuecomment-419775549
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46445&attempt_id=ead4d92b-fa99-4764-ae25-2c3974708bca)

The following builds were skipped because they don't evaluate on aarch64-linux: rPackages.RPostgres

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
