From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] limesuite: 18.04.1 -> 18.06.0
Date: Tue, 19 Jun 2018 15:59:08 +0000
Message-ID: <42248.c398452200@nixpkgs.nixlore.dev>
In-Reply-To: <42248@nixpkgs.nixlore.dev>
References: <42248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42248#issuecomment-398452200
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42248&attempt_id=adb48b86-cc1d-452b-9d84-9c10c140c629)

The following builds were skipped because they don't evaluate on x86_64-darwin: limesuite

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
