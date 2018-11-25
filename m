From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sage: add jupyter notebook support
Date: Sun, 25 Nov 2018 15:09:43 +0000
Message-ID: <51030.c441447301@nixpkgs.nixlore.dev>
In-Reply-To: <51030@nixpkgs.nixlore.dev>
References: <51030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51030#issuecomment-441447301
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51030&attempt_id=e1fa5e21-2b73-46a4-b85a-5206365fbb17)

The following builds were skipped because they don't evaluate on aarch64-linux: sage

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
