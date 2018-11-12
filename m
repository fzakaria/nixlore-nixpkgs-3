From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] argp-standalone: init at 1.3
Date: Mon, 12 Nov 2018 04:10:36 +0000
Message-ID: <48738.c437747747@nixpkgs.nixlore.dev>
In-Reply-To: <48738@nixpkgs.nixlore.dev>
References: <48738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48738#issuecomment-437747747
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48738&attempt_id=9a9633ef-4f57-4219-943d-5db8bb830e58)

The following builds were skipped because they don't evaluate on aarch64-linux: argp-standalone

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
