From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cstore_fdw: 1.6.0 -> 1.6.1
Date: Thu, 09 Aug 2018 01:51:40 +0000
Message-ID: <44792.c411611379@nixpkgs.nixlore.dev>
In-Reply-To: <44792@nixpkgs.nixlore.dev>
References: <44792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44792#issuecomment-411611379
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44792&attempt_id=15f8cadb-0534-44e2-9bb4-07e30e149fe9)

The following builds were skipped because they don't evaluate on x86_64-darwin: cstore_fdw

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
