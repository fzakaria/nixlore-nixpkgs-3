From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] liquibase: 3.5.5 -> 3.6.0
Date: Wed, 11 Apr 2018 00:07:31 +0000
Message-ID: <38710.c380285401@nixpkgs.nixlore.dev>
In-Reply-To: <38710@nixpkgs.nixlore.dev>
References: <38710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38710#issuecomment-380285401
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38710&attempt_id=214bc40a-4e9e-4150-95a0-51c91d51448e)

The following builds were skipped because they don't evaluate on aarch64-linux: liquibase

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
