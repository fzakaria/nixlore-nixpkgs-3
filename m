From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] osinfo-db: 20180514 -> 20180531
Date: Wed, 06 Jun 2018 05:55:00 +0000
Message-ID: <41532.c394948867@nixpkgs.nixlore.dev>
In-Reply-To: <41532@nixpkgs.nixlore.dev>
References: <41532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41532#issuecomment-394948867
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41532&attempt_id=edcd185d-e1a0-4a6e-82ba-d5abf36ab938)

The following builds were skipped because they don't evaluate on x86_64-darwin: osinfo-db

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
