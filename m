From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slurm: 18.08.0-1 -> 18.08.1.1
Date: Sun, 14 Oct 2018 01:31:10 +0000
Message-ID: <48357.c429588825@nixpkgs.nixlore.dev>
In-Reply-To: <48357@nixpkgs.nixlore.dev>
References: <48357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48357#issuecomment-429588825
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48357&attempt_id=1faa42b6-2340-4d67-be20-bbdc68ca53e4)

The following builds were skipped because they don't evaluate on x86_64-darwin: slurm

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
