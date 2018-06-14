From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] closurecompiler: 20180506 -> 20180610
Date: Thu, 14 Jun 2018 15:44:42 +0000
Message-ID: <42021.c397342562@nixpkgs.nixlore.dev>
In-Reply-To: <42021@nixpkgs.nixlore.dev>
References: <42021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42021#issuecomment-397342562
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42021&attempt_id=96f2d724-2c58-4c4d-8b97-b56a92afbef5)

The following builds were skipped because they don't evaluate on aarch64-linux: closurecompiler

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
