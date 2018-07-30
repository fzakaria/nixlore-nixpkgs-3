From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] electron-cash: 3.1.6 -> 3.3.1
Date: Mon, 30 Jul 2018 14:30:38 +0000
Message-ID: <43390.c408883912@nixpkgs.nixlore.dev>
In-Reply-To: <43390@nixpkgs.nixlore.dev>
References: <43390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43390#issuecomment-408883912
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43390&attempt_id=d4966962-49b1-4385-8453-0dfce8cd5308)

The following builds were skipped because they don't evaluate on x86_64-darwin: electron-cash

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
