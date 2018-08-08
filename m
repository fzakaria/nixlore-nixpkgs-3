From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] usbredir: 0.7.1 -> 0.8.0
Date: Wed, 08 Aug 2018 05:12:36 +0000
Message-ID: <44670.c411287411@nixpkgs.nixlore.dev>
In-Reply-To: <44670@nixpkgs.nixlore.dev>
References: <44670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44670#issuecomment-411287411
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44670&attempt_id=6b9d9b1a-6c05-48f7-b6dc-09a1879dd116)

The following builds were skipped because they don't evaluate on x86_64-darwin: usbredir

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
