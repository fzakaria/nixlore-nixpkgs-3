From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mercurialFull: 4.5.2 -> 4.6.2
Date: Mon, 30 Jul 2018 21:51:17 +0000
Message-ID: <43929.c409023602@nixpkgs.nixlore.dev>
In-Reply-To: <43929@nixpkgs.nixlore.dev>
References: <43929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43929#issuecomment-409023602
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43929&attempt_id=5472ab95-905c-43f6-8193-bf6f6335e5b8)

The following builds were skipped because they don't evaluate on x86_64-darwin: tortoisehg

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
