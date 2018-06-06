From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atom-beta: 1.28.0-beta2 -> 1.28.0-beta3
Date: Wed, 06 Jun 2018 18:28:49 +0000
Message-ID: <41597.c395168447@nixpkgs.nixlore.dev>
In-Reply-To: <41597@nixpkgs.nixlore.dev>
References: <41597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41597#issuecomment-395168447
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41597&attempt_id=0a8ad321-99eb-4fb7-ac81-013bc6e69df7)

The following builds were skipped because they don't evaluate on aarch64-linux: atom-beta

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
