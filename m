From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libytnef: 1.9.2 -> 1.9.3
Date: Sat, 11 Aug 2018 00:37:29 +0000
Message-ID: <44662.c412238089@nixpkgs.nixlore.dev>
In-Reply-To: <44662@nixpkgs.nixlore.dev>
References: <44662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44662#issuecomment-412238089
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44662&attempt_id=70344c82-f59e-425b-bd3e-02d60453b653)

The following builds were skipped because they don't evaluate on x86_64-darwin: claws-mail

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
