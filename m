From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] now-cli: 11.4.6 -> 11.5.2
Date: Fri, 09 Nov 2018 15:54:25 +0000
Message-ID: <50032.c437402759@nixpkgs.nixlore.dev>
In-Reply-To: <50032@nixpkgs.nixlore.dev>
References: <50032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50032#issuecomment-437402759
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50032&attempt_id=6feabba1-a89e-42a7-93c6-a3a677110a6d)

The following builds were skipped because they don't evaluate on x86_64-darwin: now-cli

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
