From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ctmg: add 1.2
Date: Tue, 05 Jun 2018 22:24:10 +0000
Message-ID: <41492.c394879813@nixpkgs.nixlore.dev>
In-Reply-To: <41492@nixpkgs.nixlore.dev>
References: <41492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41492#issuecomment-394879813
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41492&attempt_id=bbc87c80-3863-4830-b17e-baf5fee0101c)

The following builds were skipped because they don't evaluate on x86_64-darwin: ctmg

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
