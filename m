From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] polygraph: 4.11.0 -> 4.12.0
Date: Wed, 08 Aug 2018 11:57:59 +0000
Message-ID: <44712.c411380466@nixpkgs.nixlore.dev>
In-Reply-To: <44712@nixpkgs.nixlore.dev>
References: <44712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44712#issuecomment-411380466
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44712&attempt_id=801ba22b-a427-4526-b18a-0c3836220b07)

The following builds were skipped because they don't evaluate on x86_64-darwin: polygraph

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
