From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crystal: fix "play" subcommand
Date: Mon, 29 Oct 2018 23:26:21 +0000
Message-ID: <49422.c434117556@nixpkgs.nixlore.dev>
In-Reply-To: <49422@nixpkgs.nixlore.dev>
References: <49422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49422#issuecomment-434117556
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49422&attempt_id=c1aeb35f-c5b4-4ee1-9976-6bb5de50ea3a)

The following builds were skipped because they don't evaluate on aarch64-linux: crystal, mint, shards

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
