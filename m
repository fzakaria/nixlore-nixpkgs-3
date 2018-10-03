From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elm-format: 0.8.0 -> 0.8.1
Date: Wed, 03 Oct 2018 19:23:23 +0000
Message-ID: <47651.c426766170@nixpkgs.nixlore.dev>
In-Reply-To: <47651@nixpkgs.nixlore.dev>
References: <47651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47651#issuecomment-426766170
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47651&attempt_id=ceb17a86-7b12-4773-be4e-dcc0fc059dee)

The following builds were skipped because they don't evaluate on aarch64-linux: elmPackages.elm-format

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
