From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gzdoom: 3.4.0 -> 3.4.1
Date: Sun, 24 Jun 2018 07:05:40 +0000
Message-ID: <42499.c399734680@nixpkgs.nixlore.dev>
In-Reply-To: <42499@nixpkgs.nixlore.dev>
References: <42499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42499#issuecomment-399734680
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42499&attempt_id=ae6ea83e-ebcf-4520-988b-9cf49cfcf09c)

The following builds were skipped because they don't evaluate on x86_64-darwin: gzdoom

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
