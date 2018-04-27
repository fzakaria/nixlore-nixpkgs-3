From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] insomnia: 5.15.0 -> 5.16.0
Date: Fri, 27 Apr 2018 19:53:19 +0000
Message-ID: <39601.c385076818@nixpkgs.nixlore.dev>
In-Reply-To: <39601@nixpkgs.nixlore.dev>
References: <39601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39601#issuecomment-385076818
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39601&attempt_id=7d550a1a-758d-4a98-8533-2a326e7fb942)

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
