From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] R: update to 3.5.0 (and update package set)
Date: Tue, 24 Apr 2018 07:21:49 +0000
Message-ID: <39382.c383829903@nixpkgs.nixlore.dev>
In-Reply-To: <39382@nixpkgs.nixlore.dev>
References: <39382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39382#issuecomment-383829903
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39382&attempt_id=993400c8-9ce3-4c39-ae1d-d5e32e62d57a)

The following builds were skipped because they don't evaluate on aarch64-linux: rPackages.data_table

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
