From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpm: patch to fix w/musl, good for general use
Date: Wed, 18 Jul 2018 19:44:36 +0000
Message-ID: <43759.c406051249@nixpkgs.nixlore.dev>
In-Reply-To: <43759@nixpkgs.nixlore.dev>
References: <43759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43759#issuecomment-406051249
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43759&attempt_id=d264d1d0-bbd2-42d9-aa6d-35ff0e4064c4)

The following builds were skipped because they don't evaluate on x86_64-darwin: gpm

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
