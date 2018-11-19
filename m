From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] closurecompiler: 20180910 -> 20181008
Date: Mon, 19 Nov 2018 21:54:17 +0000
Message-ID: <50792.c440055314@nixpkgs.nixlore.dev>
In-Reply-To: <50792@nixpkgs.nixlore.dev>
References: <50792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50792#issuecomment-440055314
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50792&attempt_id=0c315675-a055-406f-ac16-9e2f77cd4553)

The following builds were skipped because they don't evaluate on aarch64-linux: closurecompiler

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
