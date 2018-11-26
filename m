From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quantomatic: init at 0.7
Date: Mon, 26 Nov 2018 21:58:57 +0000
Message-ID: <51064.c441814813@nixpkgs.nixlore.dev>
In-Reply-To: <51064@nixpkgs.nixlore.dev>
References: <51064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51064#issuecomment-441814813
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51064&attempt_id=24ed6fe7-0e31-4f14-9f91-561697004bda)

The following builds were skipped because they don't evaluate on aarch64-linux: quantomatic

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
