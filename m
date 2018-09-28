From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.term-rewriting: doJailbreak and dontCheck
Date: Fri, 28 Sep 2018 08:43:22 +0000
Message-ID: <47456.c425366333@nixpkgs.nixlore.dev>
In-Reply-To: <47456@nixpkgs.nixlore.dev>
References: <47456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47456#issuecomment-425366333
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47456&attempt_id=b45f6a55-9e1f-48a1-9303-cbff8963ca81)

The following builds were skipped because they don't evaluate on aarch64-linux: haskellPackages.term-rewriting

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
