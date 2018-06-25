From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] udisks2: revive musl patching
Date: Mon, 25 Jun 2018 15:07:04 +0000
Message-ID: <42568.c399985235@nixpkgs.nixlore.dev>
In-Reply-To: <42568@nixpkgs.nixlore.dev>
References: <42568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42568#issuecomment-399985235
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42568&attempt_id=59da2356-5dd5-47cb-862e-1050abcc4004)

The following builds were skipped because they don't evaluate on x86_64-darwin: udisks2

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
