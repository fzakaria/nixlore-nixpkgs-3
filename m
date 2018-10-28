From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rstudio 1.1.456 -> 1.1.463
Date: Sun, 28 Oct 2018 00:30:04 +0000
Message-ID: <49313.c433666339@nixpkgs.nixlore.dev>
In-Reply-To: <49313@nixpkgs.nixlore.dev>
References: <49313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49313#issuecomment-433666339
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49313&attempt_id=3331d3c9-d31d-41a4-8a11-9e40f5429f76)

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
