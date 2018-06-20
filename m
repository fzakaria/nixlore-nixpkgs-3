From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.igraph: fix Darwin build
Date: Wed, 20 Jun 2018 17:45:20 +0000
Message-ID: <42290.c398837575@nixpkgs.nixlore.dev>
In-Reply-To: <42290@nixpkgs.nixlore.dev>
References: <42290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42290#issuecomment-398837575
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42290&attempt_id=d12350d4-0c52-41b7-88cc-76f49dea184a)

The following builds were skipped because they don't evaluate on aarch64-linux: rPackages.igraph

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
