From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ammonite: 1.2.0 -> 1.2.1
Date: Fri, 21 Sep 2018 01:15:23 +0000
Message-ID: <47092.c423382797@nixpkgs.nixlore.dev>
In-Reply-To: <47092@nixpkgs.nixlore.dev>
References: <47092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47092#issuecomment-423382797
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47092&attempt_id=5fc16bd0-ed6e-4348-8059-6d6029c8a82b)

The following builds were skipped because they don't evaluate on aarch64-linux: ammonite

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
