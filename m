From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] folly: 2018.06.11.00 -> 2018.06.18.00
Date: Sun, 24 Jun 2018 07:59:38 +0000
Message-ID: <42505.c399737665@nixpkgs.nixlore.dev>
In-Reply-To: <42505@nixpkgs.nixlore.dev>
References: <42505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42505#issuecomment-399737665
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42505&attempt_id=33f04621-1c70-4a8f-8998-aeb395d571ed)

The following builds were skipped because they don't evaluate on x86_64-darwin: folly

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
