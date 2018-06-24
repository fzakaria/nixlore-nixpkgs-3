From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cfr: 0.128 -> 0.130
Date: Sun, 24 Jun 2018 14:11:46 +0000
Message-ID: <42528.c399759543@nixpkgs.nixlore.dev>
In-Reply-To: <42528@nixpkgs.nixlore.dev>
References: <42528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42528#issuecomment-399759543
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42528&attempt_id=a3edb8b4-3388-4916-8437-dd26d06fb725)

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
