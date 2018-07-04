From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] createrepo_c: 0.10.0 -> 0.11.0
Date: Wed, 04 Jul 2018 21:47:05 +0000
Message-ID: <43034.c402563503@nixpkgs.nixlore.dev>
In-Reply-To: <43034@nixpkgs.nixlore.dev>
References: <43034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43034#issuecomment-402563503
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43034&attempt_id=5b10090e-13f5-43c1-927d-67c1be1e8214)

The following builds were skipped because they don't evaluate on x86_64-darwin: createrepo_c

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
