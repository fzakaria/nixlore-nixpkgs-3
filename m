From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] retroshare: mark as broken
Date: Tue, 25 Sep 2018 16:45:02 +0000
Message-ID: <47350.c424417424@nixpkgs.nixlore.dev>
In-Reply-To: <47350@nixpkgs.nixlore.dev>
References: <47350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47350#issuecomment-424417424
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47350&attempt_id=87c5d33c-d6a9-45db-9761-3dc93431ad59)

The following builds were skipped because they don't evaluate on aarch64-linux: retroshare

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
