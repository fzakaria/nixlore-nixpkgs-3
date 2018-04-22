From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Mono: add vulnerabilities
Date: Sun, 22 Apr 2018 22:16:01 +0000
Message-ID: <39344.c383416653@nixpkgs.nixlore.dev>
In-Reply-To: <39344@nixpkgs.nixlore.dev>
References: <39344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39344#issuecomment-383416653
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39344&attempt_id=1d7be4c2-2d7e-4acc-9524-0e28fdd6e5ce)

The following builds were skipped because they don't evaluate on aarch64-linux: mono

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
