From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keyutils: 1.5.10 -> 1.6
Date: Mon, 19 Nov 2018 13:45:38 +0000
Message-ID: <50723.c439897456@nixpkgs.nixlore.dev>
In-Reply-To: <50723@nixpkgs.nixlore.dev>
References: <50723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50723#issuecomment-439897456
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50723&attempt_id=946f6e48-1346-4e97-bfa8-3d96d23909a4)

The following builds were skipped because they don't evaluate on x86_64-darwin: keyutils

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
