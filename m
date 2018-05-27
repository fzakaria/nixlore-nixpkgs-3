From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calibre: 3.23.0 -> 3.24.1
Date: Sun, 27 May 2018 00:36:57 +0000
Message-ID: <41122.c392296880@nixpkgs.nixlore.dev>
In-Reply-To: <41122@nixpkgs.nixlore.dev>
References: <41122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41122#issuecomment-392296880
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41122&attempt_id=ad6d76f0-b6b7-4d2d-b70c-11b78a2f4199)

The following builds were skipped because they don't evaluate on x86_64-darwin: calibre

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
