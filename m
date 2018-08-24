From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lxcfs: 3.0.1 -> 3.0.2
Date: Fri, 24 Aug 2018 09:18:36 +0000
Message-ID: <45561.c415703283@nixpkgs.nixlore.dev>
In-Reply-To: <45561@nixpkgs.nixlore.dev>
References: <45561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45561#issuecomment-415703283
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45561&attempt_id=5f4dae46-3a5e-4804-8318-2c9e9cb460fa)

The following builds were skipped because they don't evaluate on x86_64-darwin: lxcfs

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
