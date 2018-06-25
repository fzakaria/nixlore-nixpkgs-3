From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] multimc: fix build with Qt 5.11, fix desktop icon
Date: Mon, 25 Jun 2018 09:48:53 +0000
Message-ID: <42432.c399895605@nixpkgs.nixlore.dev>
In-Reply-To: <42432@nixpkgs.nixlore.dev>
References: <42432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42432#issuecomment-399895605
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42432&attempt_id=6b84e6b4-26d7-42b9-8bbf-cb451e14f083)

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
