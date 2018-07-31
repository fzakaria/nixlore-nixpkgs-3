From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crystal: 0.25.0 -> 0.25.1; mint 0.1.0 -> 0.2.0
Date: Tue, 31 Jul 2018 09:55:55 +0000
Message-ID: <44237.c409164831@nixpkgs.nixlore.dev>
In-Reply-To: <44237@nixpkgs.nixlore.dev>
References: <44237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44237#issuecomment-409164831
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44237&attempt_id=162a3425-c021-45e9-9d4a-342bb40f61bd)

The following builds were skipped because they don't evaluate on aarch64-linux: mint, shards, crystal

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
