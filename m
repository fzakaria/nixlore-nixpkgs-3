From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flatpak: 0.99.1 -> 0.99.2
Date: Wed, 04 Jul 2018 08:49:41 +0000
Message-ID: <43011.c402410617@nixpkgs.nixlore.dev>
In-Reply-To: <43011@nixpkgs.nixlore.dev>
References: <43011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43011#issuecomment-402410617
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43011&attempt_id=364cff49-76bc-4ff5-90e9-5b747f5b27bc)

The following builds were skipped because they don't evaluate on x86_64-darwin: flatpak

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
