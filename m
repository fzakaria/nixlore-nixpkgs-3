From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wirelesstools: 30.pre2 -> 30
Date: Thu, 29 Mar 2018 14:35:51 +0000
Message-ID: <38042.c377255430@nixpkgs.nixlore.dev>
In-Reply-To: <38042@nixpkgs.nixlore.dev>
References: <38042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38042#issuecomment-377255430
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38042&attempt_id=2e3dc5e0-10f3-4bfd-9bac-7c5163fe66ba)

The following builds were skipped because they don't evaluate on x86_64-darwin: wirelesstools

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
