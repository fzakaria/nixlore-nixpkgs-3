From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deja-dup: fix nautilus extension breaking nautilus
Date: Mon, 18 Jun 2018 20:22:12 +0000
Message-ID: <42177.c398183025@nixpkgs.nixlore.dev>
In-Reply-To: <42177@nixpkgs.nixlore.dev>
References: <42177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42177#issuecomment-398183025
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42177&attempt_id=3e2a339d-ac8d-4329-964b-b00c31ee61db)

The following builds were skipped because they don't evaluate on x86_64-darwin: deja-dup

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
