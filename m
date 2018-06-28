From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpage: 2.5.6 -> 2.5.7
Date: Thu, 28 Jun 2018 00:54:45 +0000
Message-ID: <42689.c400876560@nixpkgs.nixlore.dev>
In-Reply-To: <42689@nixpkgs.nixlore.dev>
References: <42689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42689#issuecomment-400876560
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42689&attempt_id=2433b089-a666-4e44-99a8-b0b9e2a080ba)

The following builds were skipped because they don't evaluate on x86_64-darwin: mpage

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
