From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] insomnia: 6.0.2 -> 6.2.0
Date: Mon, 19 Nov 2018 13:55:47 +0000
Message-ID: <50724.c439900482@nixpkgs.nixlore.dev>
In-Reply-To: <50724@nixpkgs.nixlore.dev>
References: <50724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50724#issuecomment-439900482
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50724&attempt_id=08d5060c-b1a8-4322-9078-c9b8bf40fb1b)

The following builds were skipped because they don't evaluate on aarch64-linux: insomnia

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
