From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sage: fix attrname, add sagemath alias (18.09)
Date: Sat, 27 Oct 2018 12:38:37 +0000
Message-ID: <49249.c433616914@nixpkgs.nixlore.dev>
In-Reply-To: <49249@nixpkgs.nixlore.dev>
References: <49249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49249#issuecomment-433616914
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49249&attempt_id=882e4f0c-3ade-4d2f-a7ae-f35afef2865a)

The following builds were skipped because they don't evaluate on aarch64-linux: sage

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
