From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unetbootin: 657 -> 661
Date: Wed, 06 Jun 2018 00:36:13 +0000
Message-ID: <41514.c394903283@nixpkgs.nixlore.dev>
In-Reply-To: <41514@nixpkgs.nixlore.dev>
References: <41514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41514#issuecomment-394903283
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41514&attempt_id=bc0b742f-4953-41f8-9f4f-e2632f3309ac)

The following builds were skipped because they don't evaluate on x86_64-darwin: unetbootin

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
