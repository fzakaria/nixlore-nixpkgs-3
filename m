From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ccid: 1.4.27 -> 1.4.29
Date: Sun, 05 Aug 2018 14:30:29 +0000
Message-ID: <44503.c410523973@nixpkgs.nixlore.dev>
In-Reply-To: <44503@nixpkgs.nixlore.dev>
References: <44503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44503#issuecomment-410523973
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44503&attempt_id=cfdcf0b0-c45c-41df-b71a-b37e76d49975)

The following builds were skipped because they don't evaluate on x86_64-darwin: ccid

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
