From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tio: 1.30 -> 1.31
Date: Wed, 11 Jul 2018 05:12:06 +0000
Message-ID: <43322.c404047046@nixpkgs.nixlore.dev>
In-Reply-To: <43322@nixpkgs.nixlore.dev>
References: <43322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43322#issuecomment-404047046
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43322&attempt_id=ce0ffb53-d9c8-46b9-b778-e230ed530f7d)

The following builds were skipped because they don't evaluate on x86_64-darwin: tio

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
