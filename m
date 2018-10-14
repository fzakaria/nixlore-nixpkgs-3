From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pg_cron: 1.0.2 -> 1.1.2
Date: Sun, 14 Oct 2018 04:51:24 +0000
Message-ID: <48375.c429596539@nixpkgs.nixlore.dev>
In-Reply-To: <48375@nixpkgs.nixlore.dev>
References: <48375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48375#issuecomment-429596539
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48375&attempt_id=7ffd3553-6cb9-4bd3-8898-98ace00de0af)

The following builds were skipped because they don't evaluate on x86_64-darwin: pg_cron

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
