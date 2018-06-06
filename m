From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] monit: 5.25.1 -> 5.25.2
Date: Wed, 06 Jun 2018 07:00:34 +0000
Message-ID: <41535.c394962057@nixpkgs.nixlore.dev>
In-Reply-To: <41535@nixpkgs.nixlore.dev>
References: <41535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41535#issuecomment-394962057
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41535&attempt_id=7bf0bdcd-7ee9-47eb-aa81-48d20c8cb33e)

The following builds were skipped because they don't evaluate on x86_64-darwin: monit

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
