From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cfr: 0.132 -> 0_134
Date: Tue, 20 Nov 2018 03:50:52 +0000
Message-ID: <50824.c440128577@nixpkgs.nixlore.dev>
In-Reply-To: <50824@nixpkgs.nixlore.dev>
References: <50824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50824#issuecomment-440128577
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50824&attempt_id=8b9a6aff-5812-4087-8f6e-b49553cff3bb)

The following builds were skipped because they don't evaluate on aarch64-linux: cfr

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
