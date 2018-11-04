From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] 1password: 0.5.3 -> 0.5.4
Date: Sun, 04 Nov 2018 09:20:08 +0000
Message-ID: <49719.c435650917@nixpkgs.nixlore.dev>
In-Reply-To: <49719@nixpkgs.nixlore.dev>
References: <49719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49719#issuecomment-435650917
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49719&attempt_id=52896395-1cbb-4b51-9875-96f99242ecc9)

The following builds were skipped because they don't evaluate on aarch64-linux: _1password

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
