From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prettyping: init 1.0.1
Date: Wed, 05 Sep 2018 05:49:21 +0000
Message-ID: <46008.c418607149@nixpkgs.nixlore.dev>
In-Reply-To: <46008@nixpkgs.nixlore.dev>
References: <46008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46008#issuecomment-418607149
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46008&attempt_id=42d5691b-6dda-4eb6-9f7a-d934112e4d7b)

The following builds were skipped because they don't evaluate on x86_64-darwin: prettyping

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
