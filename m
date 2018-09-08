From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdf2htmlEX: mark as broken
Date: Sat, 08 Sep 2018 14:35:05 +0000
Message-ID: <46369.c419646408@nixpkgs.nixlore.dev>
In-Reply-To: <46369@nixpkgs.nixlore.dev>
References: <46369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46369#issuecomment-419646408
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46369&attempt_id=977b3fab-d0f5-471f-acc1-58a435181d7f)

The following builds were skipped because they don't evaluate on aarch64-linux: pdf2htmlEX

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
