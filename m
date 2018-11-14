From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xpra: Mark as broken
Date: Wed, 14 Nov 2018 20:35:37 +0000
Message-ID: <50365.c438808952@nixpkgs.nixlore.dev>
In-Reply-To: <50365@nixpkgs.nixlore.dev>
References: <50365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50365#issuecomment-438808952
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50365&attempt_id=10757fd4-42ee-48b0-8ea8-fb51f92f8e6b)

The following builds were skipped because they don't evaluate on aarch64-linux: xpra

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
