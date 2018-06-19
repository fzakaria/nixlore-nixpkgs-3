From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mate.caja-extensions: 1.20.0 -> 1.20.1
Date: Tue, 19 Jun 2018 23:41:58 +0000
Message-ID: <42284.c398579233@nixpkgs.nixlore.dev>
In-Reply-To: <42284@nixpkgs.nixlore.dev>
References: <42284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42284#issuecomment-398579233
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42284&attempt_id=37541d85-9f9e-4493-b1ad-b98c4fc91439)

The following builds were skipped because they don't evaluate on x86_64-darwin: mate.caja-extensions

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
