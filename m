From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] darwin.iproute2mac: init at 1.2.1
Date: Sat, 09 Jun 2018 21:16:39 +0000
Message-ID: <41768.c395999485@nixpkgs.nixlore.dev>
In-Reply-To: <41768@nixpkgs.nixlore.dev>
References: <41768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41768#issuecomment-395999485
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41768&attempt_id=b0a38de6-cc14-4cea-8d02-980516787c64)

The following builds were skipped because they don't evaluate on aarch64-linux: darwin.iproute2mac

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
