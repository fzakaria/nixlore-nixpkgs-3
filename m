From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mate.mate-applets: 1.20.1 -> 1.20.2
Date: Wed, 06 Jun 2018 08:23:55 +0000
Message-ID: <41546.c394985368@nixpkgs.nixlore.dev>
In-Reply-To: <41546@nixpkgs.nixlore.dev>
References: <41546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41546#issuecomment-394985368
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41546&attempt_id=681fe5c1-ffe6-4e81-a117-3e84a891aca1)

The following builds were skipped because they don't evaluate on x86_64-darwin: mate.mate-applets

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
