From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] remotebox: 2.4 -> 2.5
Date: Wed, 02 May 2018 17:21:52 +0000
Message-ID: <39868.c386054656@nixpkgs.nixlore.dev>
In-Reply-To: <39868@nixpkgs.nixlore.dev>
References: <39868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39868#issuecomment-386054656
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39868&attempt_id=7558103e-64c5-46dc-8538-2d16ed9dc44c)

The following builds were skipped because they don't evaluate on x86_64-darwin: remotebox

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
