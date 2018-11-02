From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [18.09] ghc: add new 8.4.4 version
Date: Fri, 02 Nov 2018 18:59:55 +0000
Message-ID: <48806.c435477075@nixpkgs.nixlore.dev>
In-Reply-To: <48806@nixpkgs.nixlore.dev>
References: <48806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48806#issuecomment-435477075
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48806&attempt_id=d2a0751c-9bef-4f67-998e-c47548107775)

The following builds were skipped because they don't evaluate on aarch64-linux: haskell.compiler.ghc844

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
