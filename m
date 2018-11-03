From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] RStudio 1.2 preview init
Date: Sat, 03 Nov 2018 18:45:54 +0000
Message-ID: <49701.c435611648@nixpkgs.nixlore.dev>
In-Reply-To: <49701@nixpkgs.nixlore.dev>
References: <49701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49701#issuecomment-435611648
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49701&attempt_id=b0a27cc7-88d7-4328-8075-8088c5e3aa0c)

The following builds were skipped because they don't evaluate on aarch64-linux: rstudio-preview

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
