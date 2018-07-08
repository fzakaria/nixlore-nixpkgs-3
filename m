From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] baresip: 0.5.9 -> 0.5.10
Date: Sun, 08 Jul 2018 10:32:59 +0000
Message-ID: <43211.c403278238@nixpkgs.nixlore.dev>
In-Reply-To: <43211@nixpkgs.nixlore.dev>
References: <43211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43211#issuecomment-403278238
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43211&attempt_id=e1d01808-d30a-4e46-81eb-68330bc4b2b6)

The following builds were skipped because they don't evaluate on x86_64-darwin: baresip

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
