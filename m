From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ptask: remove usage of nonexistent function is_error
Date: Wed, 15 Aug 2018 10:40:11 +0000
Message-ID: <45051.c413160301@nixpkgs.nixlore.dev>
In-Reply-To: <45051@nixpkgs.nixlore.dev>
References: <45051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45051#issuecomment-413160301
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45051&attempt_id=b53ad8b8-7c59-47d0-a0e4-4b328ee91132)

The following builds were skipped because they don't evaluate on x86_64-darwin: ptask

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
