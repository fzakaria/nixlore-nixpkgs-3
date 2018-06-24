From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] multimc: fix build with Qt 5.11, fix desktop icon
Date: Sun, 24 Jun 2018 22:57:07 +0000
Message-ID: <42432.c399795086@nixpkgs.nixlore.dev>
In-Reply-To: <42432@nixpkgs.nixlore.dev>
References: <42432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42432#issuecomment-399795086
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42432&attempt_id=7ec3e909-0921-43f2-8dfd-0f2933febe89)

The following builds were skipped because they don't evaluate on aarch64-linux: multimc

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
