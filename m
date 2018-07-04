From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mate.pluma: 1.21.0 -> 1.21.1
Date: Wed, 04 Jul 2018 03:00:26 +0000
Message-ID: <42966.c402349274@nixpkgs.nixlore.dev>
In-Reply-To: <42966@nixpkgs.nixlore.dev>
References: <42966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42966#issuecomment-402349274
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42966&attempt_id=56236ede-4551-43bc-9f28-1479aec7e3d1)

The following builds were skipped because they don't evaluate on x86_64-darwin: mate.pluma

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
