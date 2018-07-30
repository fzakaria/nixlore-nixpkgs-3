From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bcftools: 1.8 -> 1.9
Date: Mon, 30 Jul 2018 20:26:20 +0000
Message-ID: <43950.c408998478@nixpkgs.nixlore.dev>
In-Reply-To: <43950@nixpkgs.nixlore.dev>
References: <43950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43950#issuecomment-408998478
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43950&attempt_id=dc6b306e-9112-4037-922f-f19501a58628)

The following builds were skipped because they don't evaluate on aarch64-linux: python36Packages.pysam, python27Packages.pysam

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
