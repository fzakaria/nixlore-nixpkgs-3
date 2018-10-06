From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [18.03] oraclejdk8psu: mark as insecure
Date: Sat, 06 Oct 2018 09:47:26 +0000
Message-ID: <47959.c427560809@nixpkgs.nixlore.dev>
In-Reply-To: <47959@nixpkgs.nixlore.dev>
References: <47959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47959#issuecomment-427560809
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47959&attempt_id=f07ee1a0-dffc-4912-aa73-2609ff237a91)

The following builds were skipped because they don't evaluate on x86_64-linux: oraclejdk8psu

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
