From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netdata: 1.9.0 -> 1.10.0
Date: Sat, 04 Aug 2018 21:01:44 +0000
Message-ID: <44472.c410477422@nixpkgs.nixlore.dev>
In-Reply-To: <44472@nixpkgs.nixlore.dev>
References: <44472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44472#issuecomment-410477422
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44472&attempt_id=011e72f2-1cac-46e1-bd3e-c3168bbd7797)

The following builds were skipped because they don't evaluate on x86_64-darwin: netdata

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
