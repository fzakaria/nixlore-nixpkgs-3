From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rstudio: 1.1.442 -> 1.1.456
Date: Thu, 30 Aug 2018 14:35:20 +0000
Message-ID: <45781.c417342114@nixpkgs.nixlore.dev>
In-Reply-To: <45781@nixpkgs.nixlore.dev>
References: <45781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45781#issuecomment-417342114
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45781&attempt_id=0fc49b9b-2890-41e3-984e-622530177fc7)

The following builds were skipped because they don't evaluate on aarch64-linux: rstudio

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
