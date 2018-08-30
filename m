From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayland: 1.15.0 -> 1.16.0
Date: Thu, 30 Aug 2018 23:26:59 +0000
Message-ID: <45795.c417499959@nixpkgs.nixlore.dev>
In-Reply-To: <45795@nixpkgs.nixlore.dev>
References: <45795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45795#issuecomment-417499959
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45795&attempt_id=b6c87a46-1ffe-4bc2-8997-5eda1ab7c2b7)

The following builds were skipped because they don't evaluate on x86_64-darwin: sway, way-cooler

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
