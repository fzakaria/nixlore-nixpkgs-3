From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] citrix_receiver: allow custom certs and hooks for the installation
Date: Mon, 06 Aug 2018 13:31:50 +0000
Message-ID: <44522.c410708682@nixpkgs.nixlore.dev>
In-Reply-To: <44522@nixpkgs.nixlore.dev>
References: <44522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44522#issuecomment-410708682
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44522&attempt_id=404594d2-c870-4dfc-92a7-d8d0ced2685f)

The following builds were skipped because they don't evaluate on aarch64-linux: citrix_receiver

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
