From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lmms: 1.2.0-rc4 -> 1.2.0-rc6
Date: Sun, 15 Jul 2018 21:29:47 +0000
Message-ID: <43584.c405119775@nixpkgs.nixlore.dev>
In-Reply-To: <43584@nixpkgs.nixlore.dev>
References: <43584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43584#issuecomment-405119775
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43584&attempt_id=5303ffce-2f82-468d-9f7e-39e78abe907b)

The following builds were skipped because they don't evaluate on x86_64-darwin: lmms

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
