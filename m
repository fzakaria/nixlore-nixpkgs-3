From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plantuml: 1.2017.18 -> 1.2018.8
Date: Wed, 04 Jul 2018 03:12:53 +0000
Message-ID: <42968.c402350815@nixpkgs.nixlore.dev>
In-Reply-To: <42968@nixpkgs.nixlore.dev>
References: <42968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42968#issuecomment-402350815
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42968&attempt_id=3dcb9c7e-016c-473b-8dec-86afb6934b65)

The following builds were skipped because they don't evaluate on aarch64-linux: plantuml

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
