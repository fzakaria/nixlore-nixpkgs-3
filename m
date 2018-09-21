From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zathura: 0.4.0 -> 0.4.1
Date: Fri, 21 Sep 2018 17:29:22 +0000
Message-ID: <47140.c423613735@nixpkgs.nixlore.dev>
In-Reply-To: <47140@nixpkgs.nixlore.dev>
References: <47140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47140#issuecomment-423613735
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47140&attempt_id=7a4b11ec-f4fd-40fb-b542-ccd0da978286)

The following builds were skipped because they don't evaluate on x86_64-darwin: zathura

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
