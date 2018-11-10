From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] autofs5: 5.1.4 -> 5.1.5
Date: Sat, 10 Nov 2018 16:13:06 +0000
Message-ID: <50184.c437594876@nixpkgs.nixlore.dev>
In-Reply-To: <50184@nixpkgs.nixlore.dev>
References: <50184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50184#issuecomment-437594876
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50184&attempt_id=a2c4d6be-bdd3-45fd-b84e-a4adf7407c2a)

The following builds were skipped because they don't evaluate on x86_64-darwin: autofs5

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
