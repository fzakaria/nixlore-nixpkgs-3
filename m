From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.sbv: fix location of z3 executable
Date: Thu, 20 Sep 2018 10:55:37 +0000
Message-ID: <46956.c423139557@nixpkgs.nixlore.dev>
In-Reply-To: <46956@nixpkgs.nixlore.dev>
References: <46956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46956#issuecomment-423139557
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46956&attempt_id=db719d62-a9ac-4326-8aa3-bf76197c1c48)

The following builds were skipped because they don't evaluate on aarch64-linux: haskellPackages.sbv

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
