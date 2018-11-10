From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eventstat: 0.04.04 -> 0.04.05
Date: Sat, 10 Nov 2018 05:30:02 +0000
Message-ID: <50125.c437559903@nixpkgs.nixlore.dev>
In-Reply-To: <50125@nixpkgs.nixlore.dev>
References: <50125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50125#issuecomment-437559903
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50125&attempt_id=b4db7844-b984-4ee3-9c87-7e3ca26f6924)

The following builds were skipped because they don't evaluate on x86_64-darwin: eventstat

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
